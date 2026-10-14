`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/02/2021 04:55:55 PM
// Design Name: 
// Module Name: pll_mon_mux
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module pll_mon_mux(
    input [3:0] in_p,
    input [3:0] in_n,
    input [1:0] sel,
    output reg sig_out
    );

wire [3:0] sig_SE;

  genvar gg;
   generate
      for (gg=0; gg < 4; gg=gg+1)
      begin: PLL_MON
        IBUFDS IBUFDS_PLLMON (
          .O(sig_SE[gg]),   // 1-bit output: Buffer output
          .I(in_p[gg]),   // 1-bit input: Diff_p buffer input (connect directly to top-level port)
          .IB(in_n[gg])  // 1-bit input: Diff_n buffer input (connect directly to top-level port)
       );
      end
   endgenerate
    
   always @(sel, sig_SE)
      case (sel)
         2'b00: sig_out = sig_SE[0];
         2'b01: sig_out = sig_SE[1];
         2'b10: sig_out = sig_SE[2];
         2'b11: sig_out = sig_SE[3];
      endcase
  
    
endmodule
