`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/28/2022 04:04:08 PM
// Design Name: 
// Module Name: reset_sync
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


module reset_sync(
    input clk,
    input res_in,
    output res_out_p,
    output res_out_n
    );
    
    sync_input S0(
    .clk(clk),
    .async_in(res_in),
    .sync_out(res_out_p)
    );
    assign res_out_n = !res_out_p;

endmodule
