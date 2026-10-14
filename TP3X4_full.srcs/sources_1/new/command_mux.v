`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/14/2021 03:15:18 PM
// Design Name: 
// Module Name: command_mux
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


module command_mux(
    input [2:0] sel,
    input ser_data,
    input enable,
    output [3:0] serdata_p,
    output [3:0] serdata_n,
    output [3:0] enable_p,
    output [3:0] enable_n
    );
    
wire [3:0] ser_data_out;
wire [3:0] enable_out;

assign ser_data_out[0] = ((sel[1:0] == 2'h0) || (sel[2] == 1'b1)) ? ser_data : 1'b0;   
assign ser_data_out[1] = ((sel[1:0] == 2'h1) || (sel[2] == 1'b1)) ? ser_data : 1'b0;   
assign ser_data_out[2] = ((sel[1:0] == 2'h2) || (sel[2] == 1'b1)) ? ser_data : 1'b0;   
assign ser_data_out[3] = ((sel[1:0] == 2'h3) || (sel[2] == 1'b1)) ? ser_data : 1'b0;   

//enable is negative true
assign enable_out[0] = ((sel[1:0] == 2'h0) || (sel[2] == 1'b1)) ? enable : 1'b1;   
assign enable_out[1] = ((sel[1:0] == 2'h1) || (sel[2] == 1'b1)) ? enable : 1'b1;   
assign enable_out[2] = ((sel[1:0] == 2'h2) || (sel[2] == 1'b1)) ? enable : 1'b1;   
assign enable_out[3] = ((sel[1:0] == 2'h3) || (sel[2] == 1'b1)) ? enable : 1'b1;   

   genvar gg;
   generate
      for (gg=0; gg < 4; gg=gg+1)
      begin: CMD_OBUF
        OBUFDS OBUFDS_SERDAT (
        .O(serdata_p[gg]),   // 1-bit output: Diff_p output (connect directly to top-level port)
        .OB(serdata_n[gg]), // 1-bit output: Diff_n output (connect directly to top-level port)
        .I(ser_data_out[gg])    // 1-bit input: Buffer input
        );
        OBUFDS OBUFDS_ENABLE (
        .O(enable_p[gg]),   // 1-bit output: Diff_p output (connect directly to top-level port)
        .OB(enable_n[gg]), // 1-bit output: Diff_n output (connect directly to top-level port)
        .I(enable_out[gg])    // 1-bit input: Buffer input
        );
      end
   endgenerate


    
endmodule
