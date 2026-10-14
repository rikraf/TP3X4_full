`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/03/2021 12:24:11 PM
//This module produces a 42-bit elasped time value using a 4-phase clock at typically 250MHz for 1ns resolution
//The hold and reset inputs are asynchronous with respect to the local clocks.
//Hold should be asserted, then after a few clock cycles the data can be read, then hold released
//////////////////////////////////////////////////////////////////////////////////


module elapsed_time(
    input clk0,
    input clk1,
    input clk2,
    input clk3,
    input hold,
    input reset,
    output [41:0] elapsed_time
    );
 
    //Four 40-bit ET counters
    reg [39:0] ET0_counter = 0;
    reg [39:0] ET1_counter = 0;
    reg [39:0] ET2_counter = 0;
    reg [39:0] ET3_counter = 0;
    
    //Four hold registers 
    reg [39:0] ET0_reg;
    reg [39:0] ET1_reg;
    reg [39:0] ET2_reg;
    reg [39:0] ET3_reg;
   
    //Sync the two controls to each clock
    wire hold_sync0;
    wire hold_sync1;
    wire hold_sync2;
    wire hold_sync3;
    //An extra reg here for pipelining
    reg hold_sync0_d1;
    reg hold_sync1_d1;
    reg hold_sync2_d1;
    reg hold_sync3_d1;
    
    wire reset_sync0;
    reg reset_sync1;
    reg reset_sync2;
    reg reset_sync3;
    //Delay each to make a pulse
    reg reset_sync0_d1;
    reg reset_sync1_d1;
    reg reset_sync2_d1;
    reg reset_sync3_d1;
    
    sync_input  S_HOLD0(
        .clk(clk0),
        .async_in(hold),
        .sync_out(hold_sync0)
        );
    sync_input  S_HOLD1(
        .clk(clk1),
        .async_in(hold),
        .sync_out(hold_sync1)
        );
    sync_input  S_HOLD2(
        .clk(clk2),
        .async_in(hold),
        .sync_out(hold_sync2)
        );
    sync_input  S_HOLD3(
        .clk(clk3),
        .async_in(hold),
        .sync_out(hold_sync3)
        );
    sync_input  S_RESET(
        .clk(clk0),
        .async_in(reset),
        .sync_out(reset_sync0)
        );
  //Phase 0, use the syncronizer outputs
  always @ (posedge clk0) begin 
    reset_sync0_d1 <= reset_sync0;
    hold_sync0_d1 <= hold_sync0;
  end
  //Other phases, sync reset to phase 0
  always @ (posedge clk1) begin
    reset_sync1 <= reset_sync0;
    reset_sync1_d1 <= reset_sync1;
    hold_sync1_d1 <= hold_sync1;
  end
  always @ (posedge clk2) begin
    reset_sync2 <= reset_sync0;
    reset_sync2_d1 <= reset_sync2;
    hold_sync2_d1 <= hold_sync2;
  end
  always @ (posedge clk3) begin
    reset_sync3 <= reset_sync0;
    reset_sync3_d1 <= reset_sync3;
    hold_sync3_d1 <= hold_sync3;
  end
  
  //Make the reset pulses
  wire reset_pulse0 =  reset_sync0 && !reset_sync0_d1;
  wire reset_pulse1 =  reset_sync1 && !reset_sync1_d1;
  wire reset_pulse2 =  reset_sync2 && !reset_sync2_d1;
  wire reset_pulse3 =  reset_sync3 && !reset_sync3_d1;
  
  //Counter behavior
    always @ (posedge clk0) begin
        if (reset_pulse0) ET0_counter <= 0;
        else ET0_counter <= ET0_counter + 1;
        if (!hold_sync0_d1) ET0_reg <= ET0_counter;
    end
    always @ (posedge clk1) begin
        if (reset_pulse1) ET1_counter <= 0;
        else ET1_counter <= ET1_counter + 1;
        if (!hold_sync1_d1) ET1_reg <= ET1_counter;
    end
    always @ (posedge clk2) begin
        if (reset_pulse2) ET2_counter <= 0;
        else ET2_counter <= ET2_counter + 1;
        if (!hold_sync2_d1) ET2_reg <= ET2_counter;
    end
    always @ (posedge clk3) begin
        if (reset_pulse3) ET3_counter <= 0;
        else ET3_counter <= ET3_counter + 1;
        if (!hold_sync3_d1) ET3_reg <= ET3_counter;
    end

//We'll generate the two LSBs combinatorially from the four phases of ET, calling them A, B, C, D
//No need to worry about timing here, since we have a lot of time while the ET values are held
wire A_gt_B = ET0_reg > ET1_reg;
wire B_gt_C = ET1_reg > ET2_reg;
wire C_gt_D = ET2_reg > ET3_reg;
reg ET_bit0;
reg ET_bit1;
always @ (A_gt_B, B_gt_C, C_gt_D)
    case ({A_gt_B, B_gt_C, C_gt_D})
    3'b000: ET_bit0 = 0;
    3'b100: ET_bit0 = 1;
    3'b010: ET_bit0 = 0;
    3'b001: ET_bit0 = 1;
    default:ET_bit0 = 1'bx;
    endcase
always @ (A_gt_B, B_gt_C, C_gt_D)
    case ({A_gt_B, B_gt_C, C_gt_D})
    3'b000: ET_bit1 = 0;
    3'b100: ET_bit1 = 0;
    3'b010: ET_bit1 = 1;
    3'b001: ET_bit1 = 1;
    default:ET_bit1 = 1'bx;
    endcase
    
assign elapsed_time = {ET3_reg, ET_bit1, ET_bit0};


endmodule
