`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
/*
Module accepts a 32-bit data word, ram_addr_reset, and ram_write, allowing the loading of a 
16k-by-32 RAM.  A rising edge on trigger causes the serial transmission
to start, the bitstream being produced on erial_data_out, with length determined
by the value packet_length (# bits in bitstream = 32*packet_length)
Bitstream is bracketed by data_enable_out, which is de-asserted after packet_length * 32
clocks.  (To leave some time for an EOC response from the ASIC, set packet_length
to a couple extra).
*/
//////////////////////////////////////////////////////////////////////////////////


module command_out_v2
    #(parameter FAMILY = "KCU")
    (
    input clk,          //40MHz, inverted from that sent to the ASIC
    input [31:0] ram_data,
    input ram_addr_reset,
    input ram_write,
    input [13:0] packet_length,
    input trigger,
    //trig44 is driven by the OR of the ext_trig and soft_trig, sync'ed to axi_clk
    input hw_trig44,
    //trig46 is driven by the shutter signal to the ASIC
    input hw_trig46,
    input hw_trig_enable,
    input reset_44_timer,  //sync to clk
    input send_44_on_trig,  //async
    output serial_data_out,
    output data_enable_out,
    output ser_clk_out,
    output refclk_40
    );

//Need to sync these to the local clock, so we can edge-detect
wire ram_write_sync;
sync_input S0
    (.data_in(ram_write),
    .data_out(ram_write_sync),
    .clk(clk));
wire trigger_sync;
sync_input S1
    (.data_in(trigger),
    .data_out(trigger_sync),
    .clk(clk));
wire ram_addr_reset_sync;
    sync_input S2
    (.data_in(ram_addr_reset),
    .data_out(ram_addr_reset_sync),
    .clk(clk));
wire hw_trig44_sync;
sync_input S3
    (.data_in(hw_trig44 && send_44_on_trig),
    .data_out(hw_trig44_sync),
    .clk(clk));
wire hw_trig46_sync;
sync_input S4
    (.data_in(hw_trig46),
    .data_out(hw_trig46_sync),
    .clk(clk));

//A RAM to store the command data
wire [31:0] ram_data_out;
wire [13:0] ram_address;
wire ram_wea;
command_ram COMRAM (
  .clka(clk),    // input wire clka
  .ena(1'b1),      // input wire ena
  .wea(ram_wea),      // input wire [0 : 0] wea
  .addra(ram_address),  // input wire [13 : 0] addra
  .dina(ram_data),    // input wire [31 : 0] dina
  .douta(ram_data_out)  // output wire [31 : 0] douta
);

//We want to delay 0x46 (TimeRisingShutterLow) by 3us because we want it to occur after the leading edge of the shutter, because
// if the time between trigger and first shutter is small, this module will try to send out the 0x46 while it is still
// sending out 0x44.  Make a counter to do the delay
reg hw_trig46_d1 = 0;
reg [6:0] hwtrig_46_delay_ctr = 0;
wire hwtrig_46_RE = hw_trig46_sync && !hw_trig46_d1;
parameter hwtrig_46_ticks = 120;
wire hwtrig_46_delayed = (hwtrig_46_delay_ctr == hwtrig_46_ticks);
reg hwtrig_46_delayed_d1;
wire hwtrig_46_delayed_pulse = hwtrig_46_delayed && !hwtrig_46_delayed_d1;

//We also want to send 0x44 (RequestTimeLow) at the trigger and every 409.6 us after, to remove 
// the timing ambiguity related to the wrapping of the shutter time reported with the events
reg [13:0] hwtrig_44_ctr = 0;
reg hw_trig44_d1 = 0;
wire hw_trig44_pulse = hw_trig44_sync && !hw_trig44_d1;
//We send the request before the counter wraps, because it takes at least 64b*25ns = 1.6us for the ASIC to respond
wire recurrent_trig44_pulse = (hwtrig_44_ctr == 14'h3fc5) && hw_trig46_sync;

//The hw_trig shifts out a 48b command whose command byte is either 0x44 or 0x46
//wire [7:0] hw_trig_val = hw_trig_enable ? (hwtrig_46_delayed_d1 ? 8'h46 : 8'h44) : 8'h0;
wire [7:0] hw_trig_val = hwtrig_46_delayed_d1 ? 8'h46 : 8'h44;
//Need to remember which trigger source, since the hw_trig makes a single, 48b command
reg hw_triggered = 0;
//We'll OR together the two hw_trigs and make a pulse, they behave the same except for the value of the last 8b
//wire hw_trig = recurrent_trig44_pulse || (hw_trig_enable && (hw_trig44_sync || hwtrig_46_delayed));
//wire hw_trig = recurrent_trig44_pulse || (hw_trig_enable && hwtrig_46_delayed);
//June 22, 2023:
wire hw_trig = recurrent_trig44_pulse || (hw_trig_enable && (hwtrig_46_delayed_pulse || hw_trig44_pulse));
reg hw_trig_reg;
wire hw_trig_pulse = hw_trig && !hw_trig_reg;
reg hw_trig_pulse_d1;

//Set packet_length to 4 for hw_trig
wire [13:0] packet_length_sw = hw_triggered ? 14'h4 : packet_length;
//Output shift register
reg [63:0] shift_reg;
//Load parallel word when high, shift when low
wire SR_load;
always @ (posedge clk) begin
    if (SR_load) shift_reg <= hw_triggered ? {8'haa, 32'h0, hw_trig_val, 16'h0} : {ram_data_out, 32'h0};
    else shift_reg <= {shift_reg[62:0], 1'b0};
end
//Data is sent out MSB first
assign serial_data_out = shift_reg[63];

//Edge-detect two signals to make pulses
reg ram_write_sync_d1;
wire ram_write_pulse = ram_write_sync && !ram_write_sync_d1;
reg trigger_sync_d1;
wire trigger_pulse = (trigger_sync && !trigger_sync_d1) || hw_trig_pulse_d1 || recurrent_trig44_pulse;

//A 7-bit counter to count bits in a word
reg [6:0] bit_count = 0;
//A 14-bit word counter to address the RAM
reg [13:0] word_count = 0;
reg enable_reg = 0;

reg reset_44_timer_d1;
wire reset_hwtrig_44_ctr = reset_44_timer && !reset_44_timer_d1;
assign ram_address = word_count;
always @ (posedge clk) begin
    reset_44_timer_d1 <= reset_44_timer;
    hw_trig44_d1 <= hw_trig44_sync;
    hw_trig46_d1 <= hw_trig46_sync;
    hwtrig_46_delayed_d1 <= hwtrig_46_delayed;
    //July 11 2023
    //if (hw_trig44_pulse) hwtrig_44_ctr <= 0;
    if (reset_hwtrig_44_ctr && !reset_44_timer_d1) hwtrig_44_ctr <= 0;
    //if (hwtrig_46_RE) hwtrig_44_ctr <= 0;
    else hwtrig_44_ctr <= hwtrig_44_ctr + 1;
    if (hwtrig_46_RE) hwtrig_46_delay_ctr <= 0;
    else if (hwtrig_46_delay_ctr < hwtrig_46_ticks + 1) hwtrig_46_delay_ctr <= hwtrig_46_delay_ctr + 1;
    hw_trig_reg <= hw_trig;
    hw_trig_pulse_d1 <= hw_trig_pulse;
    //We set the hw_triggered reg for 64 clocks following a hw_trig
    if (hw_trig_pulse) hw_triggered <= 1;
    else if (&bit_count) hw_triggered <= 0;
    ram_write_sync_d1 <= ram_write_sync;
    trigger_sync_d1 <= trigger_sync;
    if (trigger_pulse) enable_reg <= 1;
    else if ((word_count == packet_length_sw) && (bit_count[4:0] == 5'h1f)) enable_reg <= 0;
    if (trigger_pulse) bit_count <= 6'h0;
    else if (enable_reg) bit_count <= bit_count + 1;
    if (trigger_pulse || ram_addr_reset_sync) word_count <= 14'h0;
    //Need to inc ram address a couple cycles before data is needed, due to latency through RAM
    //When writing data, increment on the write pulse
    else if ((bit_count[4:0] == 5'd28) || ram_write_pulse) word_count <= word_count + 1;
end
//assign SR_load = trigger_pulse || &(bit_count[4:0]);
//Load the SR when a sw_trig occurs, and every 32b after, or when a hw_trig occurs
assign SR_load = hw_triggered ? hw_trig_pulse_d1 : (trigger_pulse || &(bit_count[4:0]));
assign ram_wea = ram_write_pulse;
//enable to ASIC is negative-true
assign data_enable_out = !enable_reg;
   generate
      if (FAMILY == "KCU") begin: KCU_ODDRs
          ODDRE1 #(
              .IS_C_INVERTED(1'b0),      // Optional inversion for C
              .IS_D1_INVERTED(1'b0),     // Unsupported, do not use
              .IS_D2_INVERTED(1'b0),     // Unsupported, do not use
              .SIM_DEVICE("ULTRASCALE"), // Set the device version for simulation functionality (ULTRASCALE)
              .SRVAL(1'b0)               // Initializes the ODDRE1 Flip-Flops to the specified value (1'b0, 1'b1)
           )
           ODDRE1_SER_CLK (
              .Q(ser_clk_out),   // 1-bit output: Data output to IOB
              .C(clk),   // 1-bit input: High-speed clock input
              .D1(1'b0), // 1-bit input: Parallel data input 1
              .D2(1'b1), // 1-bit input: Parallel data input 2
              .SR(1'b0)  // 1-bit input: Active-High Async Reset
           );

          ODDRE1 #(
              .IS_C_INVERTED(1'b0),      // Optional inversion for C
              .IS_D1_INVERTED(1'b0),     // Unsupported, do not use
              .IS_D2_INVERTED(1'b0),     // Unsupported, do not use
              .SIM_DEVICE("ULTRASCALE"), // Set the device version for simulation functionality (ULTRASCALE)
              .SRVAL(1'b0)               // Initializes the ODDRE1 Flip-Flops to the specified value (1'b0, 1'b1)
           )
           ODDRE1_REF_CLK (
              .Q(refclk_40),   // 1-bit output: Data output to IOB
              .C(clk),   // 1-bit input: High-speed clock input
              .D1(1'b0), // 1-bit input: Parallel data input 1
              .D2(1'b1), // 1-bit input: Parallel data input 2
              .SR(1'b0)  // 1-bit input: Active-High Async Reset
           );
        
        end else begin: KINTEX_ODDRs
           ODDR #(
              .DDR_CLK_EDGE("OPPOSITE_EDGE"), // "OPPOSITE_EDGE" or "SAME_EDGE" 
              .INIT(1'b0),    // Initial value of Q: 1'b0 or 1'b1
              .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
           ) ODDR_SER_CLK (
              .Q(ser_clk_out),   // 1-bit DDR output
              .C(clk),   // 1-bit clock input
              .CE(1'b1), // 1-bit clock enable input
              .D1(1'b0), // 1-bit data input (positive edge)
              .D2(1'b1), // 1-bit data input (negative edge)
              .R(1'b0),   // 1-bit reset
              .S(1'b0)    // 1-bit set
           );
         
           ODDR #(
              .DDR_CLK_EDGE("OPPOSITE_EDGE"), // "OPPOSITE_EDGE" or "SAME_EDGE" 
              .INIT(1'b0),    // Initial value of Q: 1'b0 or 1'b1
              .SRTYPE("SYNC") // Set/Reset type: "SYNC" or "ASYNC" 
           ) ODDR_REF_CLK (
              .Q(refclk_40),   // 1-bit DDR output
              .C(clk),   // 1-bit clock input
              .CE(1'b1), // 1-bit clock enable input
              .D1(1'b0), // 1-bit data input (positive edge)
              .D2(1'b1), // 1-bit data input (negative edge)
              .R(1'b0),   // 1-bit reset
              .S(1'b0)    // 1-bit set
           );
      end
   endgenerate

endmodule
