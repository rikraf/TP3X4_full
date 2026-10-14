`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
//Edge-triggered, non-retriggerable oneshot
//////////////////////////////////////////////////////////////////////////////////

module oneshot(
    input trig,
    input clk,
    output os_out
    );
   parameter pw = 6; 
    
   wire Q0;
   wire Q0_rst;
   reg [3:0]count = 0;
   
   //make a clk-sync version of trig to do the resetting
   wire trig_sync;
   sync_input S0
    (.data_in(trig),
    .data_out(trig_sync),
    .clk(clk));

    reg trig_sync_d1 = 0;
    always @ (posedge clk) trig_sync_d1 <= trig_sync;
    wire trig_sync_pulse = trig_sync && !trig_sync_d1;
 
   FDPE #(
      .INIT(1'b0),            // Initial value of register, 1'b0, 1'b1
      // Programmable Inversion Attributes: Specifies the use of the built-in programmable inversion
      .IS_C_INVERTED(1'b0),   // Optional inversion for C
      .IS_D_INVERTED(1'b0),   // Optional inversion for D
      .IS_PRE_INVERTED(1'b0)  // Optional inversion for PRE
   )
   FDPE_0 (
      .Q(Q0),     // 1-bit output: Data
      .C(clk),     // 1-bit input: Clock
      .CE(Q0_rst),   // 1-bit input: Clock enable
      .D(1'b0),     // 1-bit input: Data
      .PRE(trig && !trig_sync)  // 1-bit input: Asynchronous preset
   );


always @ (posedge clk) begin
    if (trig_sync_pulse) count <= 0;
    else if (count < pw)  count <= count + 1;
end
assign Q0_rst = (count == pw - 1);
assign os_out = Q0;


endmodule
