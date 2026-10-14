`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/15/2023 04:04:41 PM
// Design Name: 
// Module Name: command_out_t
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


module command_out_t();
    
  reg clk40;
  reg hw_trig44;
  reg hw_trig46;
  wire data_out;
  wire enable_out;
  wire clk_out;
  
    
  parameter PERIOD = 25.0;

   always begin
      clk40 = 1'b0;
      #(PERIOD/2) clk40 = 1'b1;
      #(PERIOD/2);
   end

    command_out_v2 UUT 
    (
    .clk(clk40),          //40MHz, inverted from that sent to the ASIC
    .ram_data(32'h0),
    .ram_addr_reset(1'h0),
    .ram_write(1'h0),
    .packet_length(14'h0),
    .trigger(1'h0),
    //trig44 is driven by the OR of the ext_trig and soft_trig, sync'ed to axi_clk
    .hw_trig44(hw_trig44),
    //trig46 is driven by the shutter signal to the ASIC
    .hw_trig46(hw_trig46),
    .hw_trig_enable(1'b1),
    .serial_data_out(data_out),
    .data_enable_out(enable_out),
    .ser_clk_out(clk_out),
    .refclk_40()
    );

    initial begin
    hw_trig44 = 0;
    hw_trig46 = 0;
    #100;
    hw_trig44 = 1;
    #PERIOD;
    hw_trig44 = 0;
    #10000;
    hw_trig46 = 1;
    #500000;
    hw_trig46 = 0;
    #100000;
    hw_trig46 = 1;
    #500000;
    hw_trig46 = 0;
    
   #1000000;
    hw_trig44 = 1;
    #PERIOD;
    hw_trig44 = 0;
    #10000;
    hw_trig46 = 1;
    #500000;
    hw_trig46 = 0;
    #100000;
    hw_trig46 = 1;
    #500000;
    hw_trig46 = 0;
     
    
    end
    
    
endmodule
