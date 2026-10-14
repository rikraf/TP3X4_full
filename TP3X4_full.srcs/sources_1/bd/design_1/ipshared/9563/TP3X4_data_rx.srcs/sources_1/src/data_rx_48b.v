`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
/*
Accepts 8 8B/10B encoded DDR streams and a source-synch clock.  Receives and
decodes them, finding the commas indicating word boundaries.  Writes to 8
FIFOs.  Data is read out of these fifos into a single fifo, then a state machine
reads these data and writes them to a 64-bit AXI Stream
*/
//////////////////////////////////////////////////////////////////////////////////
//Revision 10/24/22
//Add a time_tag input, whose rising edge will be tagged with the elapsed_time counter
//  reported in a new pseudo-packet with a 0x5C header.
//  Added !trigger_sync term in input to one_shot, so a wide trigger wouldn't cancel half-sec tag



module data_rx_48b(
    input data_clk,
    input rd_clk,   //This will be the 156.25MHz 10GbE clock
    input reset_rd_clk, //sync to rd_clk
    input axi_clk,  //
    input [7:0] ser_data,
    input [7:0] pairmask,
    input fifo_reset,   //async
    input global_timer_reset, //async
    input mmcm_reset,           //async
    input trigger,      //async
    input timetag,     //async
    input shutter,  //sync to axi_clk
    input inhibit_pseudo_resp,
    input [2:0] tp_select,
    output [7:0] testpoints,
    output interrupt,
    output MMCM_locked,
    output [63:0] axis_tdata,
    output axis_tvalid,
    output axis_tlast,
    input axis_tready,
    input data_flow_enable, //sync to axi_clk
    input [31:0] header_rom_din,
    input header_rom_addr_reset,
    input header_rom_load,
    input psincdec,
    input psen,
    input comma_count_reset,
    input [2:0] comma_count_sel,
    input [41:0] high_res_ET,
    input [7:0] max_UDP_pkt_time,
    output hold_ET,
    output [15:0] comma_count,
    input [3:0] fake_rate
    );

parameter unique_ID = 0;
parameter use_fake_data = "TRUE";
parameter FAMILY = "KCU";

wire [1:0] my_id;
assign my_id =  (unique_ID == 3) ? 2'h3 :
                (unique_ID == 2) ? 2'h2 :
                (unique_ID == 1) ? 2'h1 : 0;

parameter COMPILE_FOR_SIM = 1;
parameter comma_plus = 10'h17c;  //10'h0fa reversed
parameter comma_minus = 10'h283; //10'h305 reversed




reg [39:0] global_timer = 0;
reg [15:0] shutter_counter = 0;

wire global_timer_reset_sync;
sync_input S2
    (.data_in(global_timer_reset),
    .data_out(global_timer_reset_sync),
    .clk(rd_clk));

//Need to sync both shutter and trigger to rd_clk
wire shutter_sync;
sync_input S12
    (.data_in(shutter),
    .data_out(shutter_sync),
    .clk(rd_clk));
reg shutter_sync_d1;

wire trigger_sync;
sync_input S13
    (.data_in(trigger),
    .data_out(trigger_sync),
    .clk(rd_clk));
reg trigger_sync_d1;

reg global_timer_reset_sync_d1;
always @ (posedge rd_clk) begin
    global_timer_reset_sync_d1 <= global_timer_reset_sync;
    trigger_sync_d1 <= trigger_sync;
    shutter_sync_d1 <= shutter_sync;
    if (global_timer_reset_sync && !global_timer_reset_sync_d1) global_timer <= 0;
    else global_timer <= global_timer + 1;
    if (trigger_sync && !trigger_sync_d1) shutter_counter <= 0;
    else if (!shutter_sync && shutter_sync_d1) shutter_counter <= shutter_counter + 1;
end

wire write_global_timer_at_half_sec;
assign write_global_timer_at_half_sec = COMPILE_FOR_SIM ? (global_timer[15] == 1'b1) : (global_timer[24] == 1'b1);

//wire write_global_timer_at_half_sec = (global_timer[24] == 1'b1);
//for sim
//wire write_global_timer_at_half_sec = (global_timer[15] == 1'b1);
reg psen_d1;
wire psen_pulse = psen && !psen_d1;
always @ (posedge axi_clk) psen_d1 <= psen;
wire clk_90deg;
  clk_wiz_1 DATA_RX_CLK
   (
   // Clock in ports
    .clk_in1(data_clk),      // input clk_in1- 40MHz only
    // Clock out ports
    .clk_out1(),     // output clk_out1 40MHz, 0 deg
    .clk_out2(clk_90deg),     // output clk_out2 40MHz, -90 deg
    //phase shift controls
    .psclk(axi_clk), // input psclk
    .psen(psen_pulse), // input psen
    .psincdec(psincdec),     // input psincdec
    .psdone(),       // output psdone
    // Status and control signals
    .reset(mmcm_reset), // input reset
    .locked(MMCM_locked));      // output locked

//Set of 8 DDR registers
wire [7:0] data_rise;
wire [7:0] data_fall;
genvar gg;
   generate
   for (gg=0; gg < 8; gg=gg+1)
   begin: IDDRs
       if (FAMILY == "KCU") begin: KCU_IDDRE1
          IDDRE1 #(
          .DDR_CLK_EDGE("SAME_EDGE_PIPELINED"), // IDDRE1 mode (OPPOSITE_EDGE, SAME_EDGE, SAME_EDGE_PIPELINED)
          .IS_CB_INVERTED(1'b1),          // Optional inversion for CB
          .IS_C_INVERTED(1'b0)            // Optional inversion for C
       )
       IDDRE1_inst (
          .Q1(data_rise[gg]), // 1-bit output: Registered parallel output 1
          .Q2(data_fall[gg]), // 1-bit output: Registered parallel output 2
          .C(clk_90deg),   // 1-bit input: High-speed clock
          .CB(clk_90deg), // 1-bit input: Inversion of High-speed clock C
          .D(ser_data[gg]),   // 1-bit input: Serial Data Input
          .R(pairmask[gg])    // 1-bit input: Active-High Async Reset
       );
       end
       else begin: KIN_IDDR
          IDDR #(
          .DDR_CLK_EDGE("SAME_EDGE_PIPELINED"), // "OPPOSITE_EDGE", "SAME_EDGE" 
                                          //    or "SAME_EDGE_PIPELINED" 
          .INIT_Q1(1'b0), // Initial value of Q1: 1'b0 or 1'b1
          .INIT_Q2(1'b0), // Initial value of Q2: 1'b0 or 1'b1
          .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
       ) IDDR_inst (
          //This way for -90deg clk
          .Q1(data_rise[gg]), // 1-bit output for positive edge of clock 
          .Q2(data_fall[gg]), // 1-bit output for negative edge of clock
          .C(clk_90deg),   // 1-bit clock input
          .CE(1'b1), // 1-bit clock enable input
          .D(ser_data[gg]),   // 1-bit DDR data input
          .R(pairmask[gg]),   // 1-bit reset
          .S(1'b0)    // 1-bit set
       );
       end 
   end
endgenerate
//Sync the fifo_reset to the write clock.  We'll use this to 
//  reset the byte counter
wire fifo_reset_wr_sync;
sync_input S0
    (.data_in(fifo_reset),
    .data_out(fifo_reset_wr_sync),
    .clk(clk_90deg));

//Set of 8 serial-parallel converters for rising data and 8 for falling data
//Need to look at 10 bits at a time to find the commas
reg [4:0] shiftreg_rise[7:0];
reg [4:0] shiftreg_fall[7:0];

integer ii;
always @ (posedge clk_90deg) begin
    for (ii = 0; ii < 8; ii = ii + 1) begin
        shiftreg_rise[ii] <= {shiftreg_rise[ii][3:0], data_rise[ii]};
        shiftreg_fall[ii] <= {shiftreg_fall[ii][3:0], data_fall[ii]};
    end
end

//Interleave the rise and fall to get 8 10-bit words
//Note that this implies that we can be certain that the LS bit is sampled by the rising edge of the clock
wire [9:0] data_10b[7:0];
generate
    for (gg=0; gg < 8; gg=gg+1)
    begin: DATA10B
    //The data comes out LS bit first. Since shiftreg_rise data comes from the Q1 output of the DDR, 
    // it arrived earlier than the shiftreg_fall data.  So shiftreg_rise[4] is the LS bit of the data
    assign data_10b[gg] = {
        shiftreg_fall[gg][0],shiftreg_rise[gg][0],
        shiftreg_fall[gg][1],shiftreg_rise[gg][1],
        shiftreg_fall[gg][2],shiftreg_rise[gg][2],
        shiftreg_fall[gg][3],shiftreg_rise[gg][3],
        shiftreg_fall[gg][4],shiftreg_rise[gg][4]
        };
    end
endgenerate

//Find the two kinds of comma for all streams
wire [7:0] cplus_found;
wire [7:0] cminus_found;
//We need to permit searching for commas at each clock cycle until sync has been found, then we search only
// when bit_count = 0.  If no comma has been seen with this alignment for 50 words, we need to start searching again
// (ASIC puts out a comma after every 8th response, =48th byte, at least)
reg [7:0] found_sync = 8'h00;
//Register this for speed
reg [7:0] found_sync_reg = 8'h00;

reg [5:0] comma_timeout_count[7:0];
//We want to shift the bytes into the 10b register, and load the 48b decoded data into the FIFO when the response is aligned
//The 60b (encoded) responses are separated by any number of 10b commas
//The byte counter gets set to 0 whenever a comma is found and wraps at 5
reg [2:0] byte_count[7:0];
//We need to count 0 to 4 to receive 10 bits in the DDR register
reg [2:0] bit_count[7:0];
//For the high-precision ET, need to ectend the HOLD signals, so extend the bit_count by one bit
reg [7:0] bit_count_wrap = 8'h0;
generate
    for (gg=0; gg < 8; gg=gg+1)
    begin: CFIND
        assign cplus_found[gg] = (data_10b[gg] == comma_plus) && ((bit_count[gg] == 0) || !found_sync[gg]); 
        assign cminus_found[gg] = (data_10b[gg] == comma_minus)&& ((bit_count[gg] == 0) || !found_sync[gg]);
    end
endgenerate

always @ (posedge clk_90deg)  begin
    for (ii=0; ii < 8; ii=ii+1) begin
        found_sync_reg[ii] <= found_sync[ii];
        if (cplus_found[ii] || cminus_found[ii]) begin
            found_sync[ii] <= 1;
            comma_timeout_count[ii] <= 0;
        end
        else begin
            if (comma_timeout_count[ii] == 6'd50) begin
                found_sync[ii] <= 0;
                comma_timeout_count[ii] <= 0;
            end
            if (byte_count[ii] == 3'h1) comma_timeout_count[ii] <= comma_timeout_count[ii] + 1;
        end
    end
end
        
    
    
//Decode to 8bits
//bit 8 is the control code flag?
wire [8:0] data_9b[7:0];
wire [7:0] dispout;
wire [7:0] code_err;
wire [7:0] disp_err;

//We have a 48-bit FIFO for each of 8 channels
wire [7:0] fifo_rd_en;
wire [7:0] fifo_empty;
wire [7:0] fifo_wr;
wire [7:0] fifo_full;
wire [47:0] fifo_data[7:0];

//We'll set a bit for each FIFO when fifo_full or wr_rst_busy goes true,
//  and clear it when a comma is detected, indicating the end of a 6B packet
wire [7:0] wr_rst_busy;
wire [7:0] rd_rst_busy;

//A 48-bit register for each channel so we can unroll the whole decoded response
reg [47:0] response_reg [7:0];
wire [47:0] fifo_in [7:0];
assign fifo_in[1] = response_reg[1];
assign fifo_in[2] = response_reg[2];
assign fifo_in[3] = response_reg[3];
assign fifo_in[4] = response_reg[4];
assign fifo_in[5] = response_reg[5];
assign fifo_in[6] = response_reg[6];
assign fifo_in[7] = response_reg[7];

//This will be shifted byte-wise when response_reg_shift is asserted  
wire [7:0]response_reg_shift;

//We'll sense the EOR code 0x71a0 or 0x71b0 in the MS 2 bytes of response reg and signal an interrupt
wire [7:0] EOR_sensed;
generate
    for (gg=0; gg < 8; gg=gg+1)
    begin: EOR_sense
        //assign EOR_sensed[gg] = ((response_reg[gg][47:32] & 16'hffef) == 16'h71a0) && fifo_wr[gg];
        assign EOR_sensed[gg] = (response_reg[gg][47:32] == 16'h7144) && fifo_wr[gg];
    end
endgenerate


generate
    for (gg=0; gg < 8; gg=gg+1)
    begin: DECODE
   decode_10B8B DEC(
  .datain(data_10b[gg]),
  .dispin(1'b0),
  .dataout(data_9b[gg]),
  .dispout(dispout[gg]),
  .code_err(code_err[gg]),
  .disp_err(disp_err[gg])
  );

//48b wide by 256 deep FIFO for each channel  
FIFO_48 CHANNEL_FIFO (
  .rst(fifo_reset),                      // input wire rst
  .wr_clk(clk_90deg),                // input wire wr_clk
  .rd_clk(rd_clk),                // input wire rd_clk
  .din(fifo_in[gg]),                      // input wire [47 : 0] din
  .wr_en(fifo_wr[gg] && !wr_rst_busy[gg]),                  // input wire wr_en
  .rd_en(fifo_rd_en[gg] && !rd_rst_busy[gg]),                  // input wire rd_en
  .dout(fifo_data[gg]),                    // output wire [47 : 0] dout
  .full(fifo_full[gg]),                    // output wire full
  .empty(fifo_empty[gg]),                  // output wire empty
  .wr_rst_busy(wr_rst_busy[gg]),      // output wire wr_rst_busy
  .rd_rst_busy(rd_rst_busy[gg])      // output wire rd_rst_busy
);

end

endgenerate


//Need to hold off the byte counter after reset until a comma has been detected
//  to insure full packets are written
reg [7:0] hold_byte_count_zero = 0;
always @ (posedge clk_90deg) begin
    for (ii = 0; ii < 8; ii = ii + 1)
    begin
        if (response_reg_shift[ii]) response_reg[ii] <= {data_9b[ii][7:0], 
                            response_reg[ii][47:40],
                            response_reg[ii][39:32],
                            response_reg[ii][31:24],
                            response_reg[ii][23:16],
                            response_reg[ii][15:8]};
                            
        if (fifo_reset_wr_sync) hold_byte_count_zero[ii] <= 1;
        else if (cplus_found[ii] || cminus_found[ii]) hold_byte_count_zero[ii] <= 0;
        if (cplus_found[ii] || cminus_found[ii]) bit_count[ii] <= 4'h1;
        else if (bit_count[ii] == 3'h4) begin
            bit_count[ii] <= 0;
            bit_count_wrap[ii] <= !bit_count_wrap[ii];
        end
        else bit_count[ii] <= bit_count[ii] + 1;
        if (hold_byte_count_zero[ii]) byte_count[ii] <= 0;
        else if (bit_count[ii] == 3'h0) begin
        //We'll reset the bytecounter to 0 at every comma, and wrap back to 1 after 6
            if (cplus_found[ii] || cminus_found[ii]) byte_count[ii] <= 3'h0;
            else if (byte_count[ii] == 3'h6) byte_count[ii] <= 3'h1;
            else byte_count[ii] <= byte_count[ii] + 1;
        end
    end
end

//A counter for each lane, to count commas, so we can adjust phase
//Need to sync the reset to the data clock
wire comma_count_reset_sync;
reg comma_count_reset_sync_d1;
wire comma_count_reset_pulse = comma_count_reset_sync && !comma_count_reset_sync_d1;

sync_input S14
    (.data_in(comma_count_reset),
    .data_out(comma_count_reset_sync),
    .clk(clk_90deg));
//We'll enable the counters for a fixed period so we can read them all at the end of that period
reg [12:0] comma_count_enable_counter;
//If we count for 8192 counts, we should find a max of about 1640 commas, since each symbol is 10
// bits long, or 5 clocks.  We'll count to full-scale, and stop.
wire comma_count_enable = !(&comma_count_enable_counter);

reg [11:0] comma_count_reg[7:0];
always @ (posedge clk_90deg) begin
    comma_count_reset_sync_d1 <= comma_count_reset_sync;
    //Reset this counter on the RE of reset, then count up to all 1s
    if (comma_count_reset_pulse) comma_count_enable_counter <= 0;
    else if (comma_count_enable) comma_count_enable_counter <= comma_count_enable_counter + 1;
    for (ii = 0; ii < 8; ii = ii + 1) begin
        if (comma_count_reset_pulse) comma_count_reg[ii] <= 0;
        else if (comma_count_enable && (cplus_found[ii] || cminus_found[ii])) comma_count_reg[ii] <= comma_count_reg[ii] + 1;
    end
end

//Mux the counters to the output bus
reg [15:0] mux_out;
    always @*
        case (comma_count_sel)
            3'h0: mux_out = comma_count_reg[0];
            3'h1: mux_out = comma_count_reg[1];
            3'h2: mux_out = comma_count_reg[2];
            3'h3: mux_out = comma_count_reg[3];
            3'h4: mux_out = comma_count_reg[4];
            3'h5: mux_out = comma_count_reg[5];
            3'h6: mux_out = comma_count_reg[6];
            3'h7: mux_out = comma_count_reg[7];
        endcase
assign comma_count = mux_out;

//We need to sync to the wr_clk each of the four events which cause a locally-generated packet to be written to FIFO0
wire shutter_wr_sync;
reg shutter_wr_sync_d1;
wire write_global_timer_at_half_sec_wr_sync;
reg write_global_timer_at_half_sec_wr_sync_d1;
wire trigger_wr_sync;
reg trigger_wr_sync_d1;
wire timetag_wr_sync;
reg timetag_wr_sync_d1;
sync_input S3
    (.data_in(shutter && !inhibit_pseudo_resp),
    .data_out(shutter_wr_sync),
    .clk(clk_90deg));
sync_input S4
    (.data_in(write_global_timer_at_half_sec && !inhibit_pseudo_resp),
    .data_out(write_global_timer_at_half_sec_wr_sync),
    .clk(clk_90deg));
sync_input S5
    (.data_in(trigger && !inhibit_pseudo_resp),
    .data_out(trigger_wr_sync),
    .clk(clk_90deg));
sync_input S10
    (.data_in(timetag && !inhibit_pseudo_resp),
    .data_out(timetag_wr_sync),
    .clk(clk_90deg));

//FIFO 0 will have the three 48b locally-generated response packets muxed in; the fifo_wr 
//  has a timeslot for each
//We want to hold the value and write it just once, in the assigned timeslot (which doesn't overlap the slot for the data written from the shiftreg/decoder)
reg prehold_shutter_count = 0;
reg prehold_global_timer_at_trig = 0;
reg prehold_global_timer_at_halfsec = 0;
reg prehold_global_timer_at_timetag = 0;
wire write_shift_reg_data_to_fifo0;
//We'll hold the counter or timer value at bit_count = 0, and write it to FIFO on bit_count = 2, 3, or 4,
// Thus allowing a few cycles of wr_clk for propagation of the value, and preventing the write
// from clobbering the ASIC write, which happens when bit_count == 0
wire hold_value = (bit_count[0] == 3'h0) && (bit_count_wrap[0] == 1'b0);
wire write_value_5C = (bit_count[0] == 3'h1) && (bit_count_wrap[0] == 1'b1);
wire write_value_60 = bit_count[0] == 3'h2;
wire write_value_58 = (bit_count[0] == 3'h3) && (bit_count_wrap[0] == 1'b1);
wire write_value_50 = (bit_count[0] == 3'h4) && (bit_count_wrap[0] == 1'b1);
reg hold_shutter_count = 0;
reg hold_global_timer_at_trig = 0;
reg hold_global_timer_at_halfsec = 0;
reg hold_global_timer_at_timetag = 0;

always @ (posedge clk_90deg) begin
    trigger_wr_sync_d1 <= trigger_wr_sync;
    timetag_wr_sync_d1 <= timetag_wr_sync;
    shutter_wr_sync_d1 <= shutter_wr_sync;
    write_global_timer_at_half_sec_wr_sync_d1 <= write_global_timer_at_half_sec_wr_sync;
    //We set each hold signal on the event and reset it on the associated timeslot
    if (shutter_wr_sync && !shutter_wr_sync_d1) prehold_shutter_count <= 1;
    else if (hold_value) prehold_shutter_count <= 0;
    if (write_global_timer_at_half_sec_wr_sync && !write_global_timer_at_half_sec_wr_sync_d1) 
        prehold_global_timer_at_halfsec <= 1;
    else if (hold_value) prehold_global_timer_at_halfsec <= 0;
    if (trigger_wr_sync && !trigger_wr_sync_d1) prehold_global_timer_at_trig <= 1;
    else if (hold_value) prehold_global_timer_at_trig <= 0;
    if (timetag_wr_sync && !timetag_wr_sync_d1) prehold_global_timer_at_timetag <= 1;
    else if (hold_value) prehold_global_timer_at_timetag <= 0;
    //we use the pre-hold signals to set the hold signals at the shift-reg fw timeslot
    if (hold_value && prehold_shutter_count) hold_shutter_count <= 1;
    else if (write_value_60) hold_shutter_count<= 0;
    if (hold_value && prehold_global_timer_at_halfsec) hold_global_timer_at_halfsec <= 1;
    else if (write_value_58) hold_global_timer_at_halfsec<= 0;
    if (hold_value && prehold_global_timer_at_trig) hold_global_timer_at_trig <= 1;
    else if (write_value_50) hold_global_timer_at_trig<= 0;
    if (hold_value && prehold_global_timer_at_timetag) hold_global_timer_at_timetag <= 1;
    else if (write_value_5C) hold_global_timer_at_timetag<= 0;
end
//Use the hold signals, sync'ed to the rd_clk, to hold the global counter values
//No need to hold the shutter counter value because it can't change between the RE and FE of shutter
wire hold_global_timer_at_trig_rd_sync;
wire hold_global_timer_at_timetag_rd_sync;
wire hold_global_timer_at_halfsec_rd_sync;
reg [41:0] global_timer_value_held;
sync_input S6
    (.data_in(hold_global_timer_at_trig),
    .data_out(hold_global_timer_at_trig_rd_sync),
    .clk(rd_clk));
sync_input S7
    (.data_in(hold_global_timer_at_halfsec),
    .data_out(hold_global_timer_at_halfsec_rd_sync),
    .clk(rd_clk));
sync_input S11
    (.data_in(hold_global_timer_at_timetag),
    .data_out(hold_global_timer_at_timetag_rd_sync),
    .clk(rd_clk));
reg [39:0] global_timer_value;
always @ (posedge rd_clk) begin
    if (!(hold_global_timer_at_trig_rd_sync || hold_global_timer_at_halfsec_rd_sync || hold_global_timer_at_timetag_rd_sync)) global_timer_value_held <= high_res_ET;
end
//We register the locally-generated responses for speed:
reg write_shutter_count;
reg write_global_timer_at_halfsec;
reg write_global_timer_at_trig;
reg write_global_timer_at_timetag;
//MUX in the three possible 48b data sources to the FIFO0
reg [47:0] fifo_mux;
always @ (response_reg[0], global_timer_value_held, shutter_counter, 
                write_global_timer_at_timetag, write_global_timer_at_halfsec, write_global_timer_at_trig, write_shutter_count)
        case ({write_global_timer_at_timetag, write_global_timer_at_halfsec, write_global_timer_at_trig, write_shutter_count})
         4'b0001: fifo_mux = {32'h60000000, shutter_counter};
         4'b0010: fifo_mux = {6'h14, global_timer_value_held};//shift left 2 for 0x50
         4'b0100: fifo_mux = {6'h16, global_timer_value_held};//shift left 2 for 0x58
         4'b1000: fifo_mux = {6'h17, global_timer_value_held};//shift left 2 for 0x5c
         default: fifo_mux = response_reg[0];
      endcase
//assign fifo_in[0] = (unique_ID == 0) ? fifo_mux : response_reg[0];
assign fifo_in[0] = fifo_mux;
//Now make a fifo_wr pulse for each in a certain timeslot so as not to interfere with writing the
// response_reg data
always @ (posedge clk_90deg) begin
    write_shutter_count <= hold_shutter_count && write_value_60;
    write_global_timer_at_halfsec <= hold_global_timer_at_halfsec && write_value_58;
    write_global_timer_at_trig <= hold_global_timer_at_trig && write_value_50;
    write_global_timer_at_timetag <= hold_global_timer_at_timetag && write_value_5C;
end
assign write_shift_reg_data_to_fifo0 = (!(pairmask[0]))&&(bit_count[0] == 4'h0) && (byte_count[0] == 3'h6) && found_sync_reg[0];
//assign fifo_wr[0] = (unique_ID == 0) ? (write_shift_reg_data_to_fifo0 ||
assign fifo_wr[0] = (write_shift_reg_data_to_fifo0 ||
                        write_global_timer_at_timetag || 
                        write_shutter_count || 
                        write_global_timer_at_halfsec || 
                        write_global_timer_at_trig)
                         && !fifo_full[0];
                        

assign response_reg_shift[0] = (bit_count[0] == 4'h0);
generate
    for (gg=1; gg < 8; gg=gg+1)
    begin: FWR
        assign response_reg_shift[gg] = (bit_count[gg] == 4'h0);
        //assign fifo_wr[gg] = (bit_count[gg] == 4'h0) && (byte_count[gg] == 3'h0) && !cplus_found[gg] && !cminus_found[gg] && !fifo_full[gg];
        assign fifo_wr[gg] = (!(pairmask[gg]))&&(bit_count[gg] == 4'h0) && (byte_count[gg] == 3'h6) && found_sync_reg[gg] && !fifo_full[gg];
    end
endgenerate

//Fake data generation.
wire [47:0] fake_rom_out;
wire fake_enabled;
reg [8:0] fake_rom_addr = 0;
reg prescale_TC = 0;
generate
      if (use_fake_data == "TRUE") begin: FAKE_LOGIC
    
    //Sync the fake_rate bits to rd_clk
    wire [3:0] fake_rate_sync;
    sync_input S_fake0 (.data_in(fake_rate[0]), .data_out(fake_rate_sync[0]),.clk(rd_clk));
    sync_input S_fake1 (.data_in(fake_rate[1]), .data_out(fake_rate_sync[1]),.clk(rd_clk));
    sync_input S_fake2 (.data_in(fake_rate[2]), .data_out(fake_rate_sync[2]),.clk(rd_clk));
    sync_input S_fake3 (.data_in(fake_rate[3]), .data_out(fake_rate_sync[3]),.clk(rd_clk));
    //A 9-bit counter to cycle through the ROM addresses
    wire inc_fake_data;
    always @ (posedge rd_clk) begin
        if (reset_rd_clk) fake_rom_addr <= 0;
        else if (inc_fake_data) fake_rom_addr <= fake_rom_addr + 1;
    end
    //A 15b counter to set the rate of the fake data output
    reg [14:0] fake_prescale;
    always @ (posedge rd_clk) begin
        if (reset_rd_clk || inc_fake_data) fake_prescale <= 0;
        else fake_prescale <= fake_prescale + 1;
    end
    //A MUX to select one of the prescaler bits to set the terminal count
    //reg prescale_TC;
       always @(fake_rate_sync, fake_prescale)
          case (fake_rate_sync)
            4'h0: prescale_TC = 1'b1;
            4'h1: prescale_TC = fake_prescale[14];
            4'h2: prescale_TC = fake_prescale[13];
            4'h3: prescale_TC = fake_prescale[12];
            4'h4: prescale_TC = fake_prescale[11];
            4'h5: prescale_TC = fake_prescale[10];
            4'h6: prescale_TC = fake_prescale[9];
            4'h7: prescale_TC = fake_prescale[8];
            4'h8: prescale_TC = fake_prescale[7];
            4'h9: prescale_TC = fake_prescale[6];
            4'ha: prescale_TC = fake_prescale[5];
            4'hb: prescale_TC = fake_prescale[4];
            4'hc: prescale_TC = fake_prescale[3];
            4'hd: prescale_TC = fake_prescale[2];
            4'he: prescale_TC = fake_prescale[1];
            4'hf: prescale_TC = fake_prescale[0];
          endcase
    assign fake_enabled = !(fake_rate_sync == 0);
    assign inc_fake_data = prescale_TC;
    end
    else begin: NO_FAKE
        assign fake_rom_out = 0;
        assign fake_enabled = 0;
    end
endgenerate
//A 48-by-512 ROM with fake data
generate
    if ((use_fake_data == "TRUE") && (unique_ID == 0)) begin: FAKE_ROM0
    fake_rom_0 FAKEROM (
      .clka(rd_clk),    // input wire clka
      .ena(1'b1),      // input wire ena
      .addra(fake_rom_addr),  // input wire [8 : 0] addra
      .douta(fake_rom_out)  // output wire [47 : 0] douta
    );
    end
    else if ((use_fake_data == "TRUE") && (unique_ID == 1)) begin: FAKE_ROM1
    fake_rom_1 FAKEROM (
      .clka(rd_clk),    // input wire clka
      .ena(1'b1),      // input wire ena
      .addra(fake_rom_addr),  // input wire [8 : 0] addra
      .douta(fake_rom_out)  // output wire [47 : 0] douta
    );
    end
    else if ((use_fake_data == "TRUE") && (unique_ID == 2)) begin: FAKE_ROM2
    fake_rom_2 FAKEROM (
      .clka(rd_clk),    // input wire clka
      .ena(1'b1),      // input wire ena
      .addra(fake_rom_addr),  // input wire [8 : 0] addra
      .douta(fake_rom_out)  // output wire [47 : 0] douta
    );
    end
    else if ((use_fake_data == "TRUE") &&  (unique_ID == 3)) begin: FAKE_ROM3
    fake_rom_3 FAKEROM (
      .clka(rd_clk),    // input wire clka
      .ena(1'b1),      // input wire ena
      .addra(fake_rom_addr),  // input wire [8 : 0] addra
      .douta(fake_rom_out)  // output wire [47 : 0] douta
    );
    end
endgenerate

//3-bit counter to select one of 8 Channel FIFOs.  We'll read them out round-robin style into a
// single ACCUMULATOR FIFO
reg [2:0]fifo_count = 0;
always @ (posedge rd_clk) begin
    if (reset_rd_clk) fifo_count <= 0;
    else fifo_count <= fifo_count + 1;
end
//Decoder
reg [7:0] fifo_sel;
always @ (fifo_count)
    case (fifo_count)
        3'h0: fifo_sel = 8'h01;
        3'h1: fifo_sel = 8'h02;
        3'h2: fifo_sel = 8'h04;
        3'h3: fifo_sel = 8'h08;
        3'h4: fifo_sel = 8'h10;
        3'h5: fifo_sel = 8'h20;
        3'h6: fifo_sel = 8'h40;
        3'h7: fifo_sel = 8'h80;
    endcase
     
//We read out each FIFO whenever it has data
generate
    for (gg=0; gg < 8; gg=gg+1)
    begin: FIFO_RD
        assign fifo_rd_en[gg] = fifo_sel[gg] && !fifo_empty[gg];
    end
endgenerate

//We accumulate all of the data from the 8 Channel FIFOs into this one FIFO, reading them out round-robin style
//FIFO is 48 bits by 2k words
wire accum_fifo_reset = reset_rd_clk;
wire [47:0] accum_fifo_in;
wire [47:0] accum_fifo_out;
wire accum_fifo_wen;
wire accum_fifo_rden;
wire accum_fifo_full;
wire accum_fifo_empty;
//FIFO is nominally 2k words, but actually 2050, so data_count is 12b
wire [11:0] accum_fifo_data_count;
FIFO_ACCUM ACCUM_FIFO (
  .clk(rd_clk),      // input wire clk
  .srst(accum_fifo_reset),    // input wire srst
  .din(accum_fifo_in),      // input wire [47 : 0] din
  .wr_en(accum_fifo_wen),  // input wire wr_en
  .rd_en(accum_fifo_rden),  // input wire rd_en
  .dout(accum_fifo_out),    // output wire [47 : 0] dout
  .full(accum_fifo_full),    // output wire full
  .empty(accum_fifo_empty),  // output wire empty
  .data_count(accum_fifo_data_count)  // output wire [11 : 0] data_count

);

//MUX to select one of the 8 channel FIFO outputs
reg [47:0]fifo_out_reg;
   always @(fake_enabled, fifo_count, fifo_data[0],fifo_data[1],fifo_data[2],fifo_data[3],fifo_data[4],fifo_data[5],fifo_data[6],fifo_data[7],fake_rom_out)
      case ({fake_enabled, fifo_count})
         4'h0: fifo_out_reg = fifo_data[0];
         4'h1: fifo_out_reg = fifo_data[1];
         4'h2: fifo_out_reg = fifo_data[2];
         4'h3: fifo_out_reg = fifo_data[3];
         4'h4: fifo_out_reg = fifo_data[4];
         4'h5: fifo_out_reg = fifo_data[5];
         4'h6: fifo_out_reg = fifo_data[6];
         4'h7: fifo_out_reg = fifo_data[7];
         default: fifo_out_reg = fake_rom_out;
      endcase
assign accum_fifo_in = fifo_out_reg;

//We write into the ACCUM_FIFO whenever any Channel FIFO has data and there's space
//assign accum_fifo_wen = (|fifo_rd_en) && !accum_fifo_full;
assign accum_fifo_wen = !accum_fifo_full && (fake_enabled ? prescale_TC : (|fifo_rd_en));

//At the output of the ACCUM FIFO we register the data when we read it so we'll have available
// the last two responses read.  We need these to fill out the 64-bit output word using three possible
// data alignments
reg [47:0] last_response = 0;
always @ (posedge rd_clk) if (accum_fifo_rden) last_response <= accum_fifo_out;

//Now a data selector to select various data alignments, or the header data
wire [63:0] header_data;
wire [63:0] header_data_muxed;
wire [1:0] word_select;
reg [63:0] data_out;
always @*
    case (word_select)
        2'h0: data_out = {accum_fifo_out[15:0], last_response};
        2'h1: data_out = {accum_fifo_out[31:0], last_response[47:16]};
        2'h2: data_out = {accum_fifo_out, last_response[47:32]};
        2'h3: data_out = header_data_muxed;
    endcase

//A counter to count through the words that have been written to the output stream
//11 bits permits up to 2048 8B words, so 16kB
reg [10:0] stream_word_count;
wire stream_word_count_en;
wire stream_word_count_reset;
always @ (posedge rd_clk) begin
    if (stream_word_count_reset) stream_word_count <= 0;
    else if (stream_word_count_en) stream_word_count <= stream_word_count + 1;
end
//We write a word to the output when tvalid and tready are true
assign stream_word_count_en = axis_tready && axis_tvalid;


//set a FF on the rising edge of timeout, and reset it when a packet has been sent
reg timeout_reg_d1 = 0;
reg timeout_req = 0;

wire inhibit_timer = (max_UDP_pkt_time == 8'hff);
//A counter to generate a timeout every 0.429 second (2^26 * 6.4ns)if no packet has been sent
reg [11:0] tc_low = 0;
reg [13:0] tc_high = 0;
reg timeout_reg = 0;
always @ (posedge rd_clk) begin
    timeout_reg_d1 <= timeout_reg;
    if (axis_tlast || reset_rd_clk) timeout_req <= 0;
    else if (timeout_reg && !timeout_reg_d1) timeout_req <= 1;
    if (axis_tlast || reset_rd_clk) begin
        tc_low <= 0;
        tc_high <= 0;
        timeout_reg <= 0;
    end
    else begin
        tc_low <= tc_low + 1;
        if (tc_low == 12'hfff) tc_high <= tc_high + 1;
        //if (tc_high == (COMPILE_FOR_SIM ? 14'h7 : 14'h3fff)) timeout_reg <= 1;    //for sim
        if (!inhibit_timer && (tc_high == (COMPILE_FOR_SIM ? 14'h7 : {max_UDP_pkt_time, 6'h3f}))) timeout_reg <= 1;    //for sim
    end
end

//A state machine to control the whole show
//Need to sync the enable to the rd_clk
wire data_flow_enable_sync;
sync_input S15
    (.data_in(data_flow_enable),
    .data_out(data_flow_enable_sync),
    .clk(rd_clk));

wire write_header_word;
//We need to force the stream output to all 1s to signal 
wire force_stream_data_all_ffs;
wire inc_header_addr_SM;
data_flow_state_machine_1 DATA_SM (
    .clk(rd_clk),
    .reset(reset_rd_clk),
    .timeout(timeout_req),
    .fifo_word_count(accum_fifo_data_count),
    .stream_word_count_reset(stream_word_count_reset),
    .stream_word_count(stream_word_count),
    .word_select(word_select),
    .enable(data_flow_enable_sync),
    .write_header_word(write_header_word),
    .inc_header_addr(inc_header_addr_SM),
    .fifo_rden(accum_fifo_rden),
    .force_all_ffs(force_stream_data_all_ffs),
    .tvalid(axis_tvalid),
    .tlast(axis_tlast),
    .tready(axis_tready)
    );
//A packet number counter
reg [13:0] packet_serno = 0;
always @ (posedge rd_clk) if (axis_tlast && axis_tvalid && axis_tready) packet_serno <= packet_serno+ 1;

//AN elapsed time counter
//reg [31:0] ET_count = 0;
//always @ (posedge rd_clk) ET_count <= ET_count + 1;
wire [31:0] ET_count = global_timer[31:0];

//A 32-by-16 (write) 64-by-8 (read) header ROM to store the Eth, IP, and UDP headers
// (need 14B for Eth header, 20B for IP header, and 8B for UDP header, = 42B)
wire header_rom_load_pulse;
reg [3:0] header_rom_4b_addr = 0;
//Since loading the RAM requires 16 writes but reading (and thus writing the header data) requires 8, we'll shift the address
// left one bit when reading
wire [3:0] header_rom_addr = write_header_word ? {header_rom_4b_addr[2:0], 1'b0} : header_rom_4b_addr;
header_rom HROM (
  .clka(rd_clk),    // input wire clka
  .ena(1'b1),      // input wire ena
  .wea(header_rom_load_pulse),      // input wire [0 : 0] wea
  .addra(header_rom_addr),  // input wire [3 : 0] addra
  .dina(header_rom_din),    // input wire [31 : 0] dina
  .douta(header_data)  // output wire [63 : 0] douta
);
//We can MUX the 48 bits of the ET_count and packet SN into the header data when the last
// header ROM word is selected
//Wait for header_rom_addr = 10, 3b addr = 5, the last word of the header, and MUX in the ET and serno
//assign header_data_muxed = (header_rom_addr == 4'd10) ? {ET_count, packet_serno, 16'h0} : header_data;
assign header_data_muxed = (header_rom_addr == 4'd10) ? {ET_count, my_id, packet_serno, 16'h0} : header_data;

//We need to sync the two lines which control writing of the header data to the rd_clk
wire header_rom_addr_reset_sync;
wire header_rom_load_sync;
sync_input S8
    (.data_in(header_rom_addr_reset),
    .data_out(header_rom_addr_reset_sync),
    .clk(rd_clk));
    
sync_input S9
    (.data_in(header_rom_load),
    .data_out(header_rom_load_sync),
    .clk(rd_clk));
reg header_rom_load_sync_d1;
wire inc_header_rom_addr;
always @ (posedge rd_clk) begin
    header_rom_load_sync_d1 <= header_rom_load_sync;
    if (data_flow_enable_sync ? stream_word_count_reset : header_rom_addr_reset_sync) header_rom_4b_addr <= 0;
    else if (inc_header_rom_addr) header_rom_4b_addr <= header_rom_4b_addr + 1;
    end
assign header_rom_load_pulse = header_rom_load_sync && !header_rom_load_sync_d1;
//We'll increment the header rom addr on the rising edge of the write command,
//  or when we've successfully written a word to the output stream
assign inc_header_rom_addr = header_rom_load_pulse || (inc_header_addr_SM && axis_tready);


assign axis_tdata = force_stream_data_all_ffs ? 64'hffffffffffffffff : data_out;  

assign testpoints[0] = axis_tready;
assign testpoints[1] = axis_tvalid;
assign testpoints[2] = axis_tlast;
assign testpoints[3] = data_flow_enable;
assign testpoints[4] = accum_fifo_full;
assign testpoints[5] = accum_fifo_empty;
assign testpoints[6] = accum_fifo_rden;
assign testpoints[7] = accum_fifo_wen;

//Need to OR in the time_tag input, differentiated
reg timetag_sync;
reg timetag_d1;
always @ (posedge rd_clk) begin
    timetag_sync <= timetag;
    timetag_d1 <= timetag_sync;
end
wire timetag_pulse = timetag && !timetag_d1;
    

//We need a HOLD pulse for the hi_res ET.  The leading edge must be not sync'ed to any clock (else we will lose the 1ns resolution); it 
// will be sync'ed to the local clocks in the ET module.
wire one_shot_out;

//Make a pulse to trigger the oneshot for the periodic timetag
reg write_global_timer_at_half_sec_d1;
always @ (posedge rd_clk) write_global_timer_at_half_sec_d1 <= write_global_timer_at_half_sec;
wire half_sec_pulse = write_global_timer_at_half_sec && !write_global_timer_at_half_sec_d1;
oneshot ET_ONESHOT(
    .trig(half_sec_pulse || (trigger && !trigger_sync) || timetag_pulse),
    .clk(rd_clk),
    .os_out(one_shot_out)
    );
    
//assign hold_ET = (hold_global_timer_at_trig || hold_global_timer_at_halfsec);
assign hold_ET = one_shot_out;
/*
//Make new TPs
always @*
    case (tp_select)
        3'h0: testpoints = fifo_full;
        3'h1: testpoints = fifo_empty;
        3'h2: testpoints = fifo_wr;
        3'h3: testpoints = fifo_rd_en;
        3'h4: testpoints = {3'h0, force_stream_data_all_ffs, accum_fifo_rden, accum_fifo_wen, accum_fifo_empty, accum_fifo_full};
        3'h5: testpoints = {4'h0, data_flow_enable, axis_tvalid, axis_tlast, axis_tready};
        3'h6: testpoints = found_sync;
        3'h7: testpoints = cminus_found;
    endcase
*/

//We'll OR all of the EOR_sensed lines, and sync them to the axi_clock, to form the interrupt output
//There is likely no use for this in the HS architecture
sync_input S1
    (.data_in(|EOR_sensed),
    .data_out(interrupt),
    .clk(rd_clk));

endmodule
