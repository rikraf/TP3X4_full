`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/12/2021 09:19:03 PM
// Design Name: 
// Module Name: eight_3_encode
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


module eight_3_encode(
    input [7:0] din,
    output reg[2:0] dout
    );
    
    always @ (din) 
    case (din)
    8'b11111110: dout = 3'h0;
    8'b11111101: dout = 3'h1;
    8'b11111011: dout = 3'h2;
    8'b11110111: dout = 3'h3;
    8'b11101111: dout = 3'h4;
    8'b11011111: dout = 3'h5;
    8'b10111111: dout = 3'h6;
    8'b01111111: dout = 3'h7;
    default:    dout = 3'h7;
    endcase
    
endmodule
