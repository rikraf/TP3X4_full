//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
//Date        : Tue Sep  5 12:16:34 2023
//Host        : RIXLAB2018 running 64-bit major release  (build 9200)
//Command     : generate_target design_1_wrapper.bd
//Design      : design_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module design_1_wrapper
   (ASIC0_Clk_n,
    ASIC0_Clk_p,
    ASIC0_Data_n,
    ASIC0_Data_p,
    ASIC1_Clk_n,
    ASIC1_Clk_p,
    ASIC1_Data_n,
    ASIC1_Data_p,
    ASIC2_Clk_n,
    ASIC2_Clk_p,
    ASIC2_Data_n,
    ASIC2_Data_p,
    ASIC3_Clk_n,
    ASIC3_Clk_p,
    ASIC3_Data_n,
    ASIC3_Data_p,
    J35,
    asic_rst_n,
    asic_rst_p,
    ddr4_sdram_act_n,
    ddr4_sdram_adr,
    ddr4_sdram_ba,
    ddr4_sdram_bg,
    ddr4_sdram_ck_c,
    ddr4_sdram_ck_t,
    ddr4_sdram_cke,
    ddr4_sdram_cs_n,
    ddr4_sdram_dm_n,
    ddr4_sdram_dq,
    ddr4_sdram_dqs_c,
    ddr4_sdram_dqs_t,
    ddr4_sdram_odt,
    ddr4_sdram_reset_n,
    default_sysclk_300_clk_n,
    default_sysclk_300_clk_p,
    enable_n,
    enable_p,
    epp_n,
    epp_p,
    ext_tp_n,
    ext_tp_p,
    ext_trigger_in,
    gt_rtl_grx_n,
    gt_rtl_grx_p,
    gt_rtl_gtx_n,
    gt_rtl_gtx_p,
    mgt_clk_sel,
    pllmon_n,
    pllmon_out,
    pllmon_p,
    pwr_enable,
    refclk_n,
    refclk_p,
    reset,
    rs232_uart_rxd,
    rs232_uart_txd,
    serclk_n,
    serclk_p,
    serdata_n,
    serdata_p,
    shutter_n,
    shutter_p,
    spi_miso,
    spi_mosi,
    spi_sclk_n,
    spi_sclk_p,
    spi_sel,
    t0sync_n,
    t0sync_p,
    testpoints,
    timetag,
    user_prog_clock_clk_n,
    user_prog_clock_clk_p);
  input ASIC0_Clk_n;
  input ASIC0_Clk_p;
  input [7:0]ASIC0_Data_n;
  input [7:0]ASIC0_Data_p;
  input ASIC1_Clk_n;
  input ASIC1_Clk_p;
  input [7:0]ASIC1_Data_n;
  input [7:0]ASIC1_Data_p;
  input ASIC2_Clk_n;
  input ASIC2_Clk_p;
  input [7:0]ASIC2_Data_n;
  input [7:0]ASIC2_Data_p;
  input ASIC3_Clk_n;
  input ASIC3_Clk_p;
  input [7:0]ASIC3_Data_n;
  input [7:0]ASIC3_Data_p;
  output [0:0]J35;
  output [0:0]asic_rst_n;
  output [0:0]asic_rst_p;
  output ddr4_sdram_act_n;
  output [16:0]ddr4_sdram_adr;
  output [1:0]ddr4_sdram_ba;
  output ddr4_sdram_bg;
  output ddr4_sdram_ck_c;
  output ddr4_sdram_ck_t;
  output ddr4_sdram_cke;
  output ddr4_sdram_cs_n;
  inout [7:0]ddr4_sdram_dm_n;
  inout [63:0]ddr4_sdram_dq;
  inout [7:0]ddr4_sdram_dqs_c;
  inout [7:0]ddr4_sdram_dqs_t;
  output ddr4_sdram_odt;
  output ddr4_sdram_reset_n;
  input default_sysclk_300_clk_n;
  input default_sysclk_300_clk_p;
  output [3:0]enable_n;
  output [3:0]enable_p;
  output [0:0]epp_n;
  output [0:0]epp_p;
  output [0:0]ext_tp_n;
  output [0:0]ext_tp_p;
  input ext_trigger_in;
  input [0:0]gt_rtl_grx_n;
  input [0:0]gt_rtl_grx_p;
  output [0:0]gt_rtl_gtx_n;
  output [0:0]gt_rtl_gtx_p;
  output [0:0]mgt_clk_sel;
  input [3:0]pllmon_n;
  output pllmon_out;
  input [3:0]pllmon_p;
  output [0:0]pwr_enable;
  output [0:0]refclk_n;
  output [0:0]refclk_p;
  input reset;
  input rs232_uart_rxd;
  output rs232_uart_txd;
  output [0:0]serclk_n;
  output [0:0]serclk_p;
  output [3:0]serdata_n;
  output [3:0]serdata_p;
  output [0:0]shutter_n;
  output [0:0]shutter_p;
  input spi_miso;
  output spi_mosi;
  output [0:0]spi_sclk_n;
  output [0:0]spi_sclk_p;
  output [2:0]spi_sel;
  output [0:0]t0sync_n;
  output [0:0]t0sync_p;
  output [7:0]testpoints;
  input timetag;
  input user_prog_clock_clk_n;
  input user_prog_clock_clk_p;

  wire ASIC0_Clk_n;
  wire ASIC0_Clk_p;
  wire [7:0]ASIC0_Data_n;
  wire [7:0]ASIC0_Data_p;
  wire ASIC1_Clk_n;
  wire ASIC1_Clk_p;
  wire [7:0]ASIC1_Data_n;
  wire [7:0]ASIC1_Data_p;
  wire ASIC2_Clk_n;
  wire ASIC2_Clk_p;
  wire [7:0]ASIC2_Data_n;
  wire [7:0]ASIC2_Data_p;
  wire ASIC3_Clk_n;
  wire ASIC3_Clk_p;
  wire [7:0]ASIC3_Data_n;
  wire [7:0]ASIC3_Data_p;
  wire [0:0]J35;
  wire [0:0]asic_rst_n;
  wire [0:0]asic_rst_p;
  wire ddr4_sdram_act_n;
  wire [16:0]ddr4_sdram_adr;
  wire [1:0]ddr4_sdram_ba;
  wire ddr4_sdram_bg;
  wire ddr4_sdram_ck_c;
  wire ddr4_sdram_ck_t;
  wire ddr4_sdram_cke;
  wire ddr4_sdram_cs_n;
  wire [7:0]ddr4_sdram_dm_n;
  wire [63:0]ddr4_sdram_dq;
  wire [7:0]ddr4_sdram_dqs_c;
  wire [7:0]ddr4_sdram_dqs_t;
  wire ddr4_sdram_odt;
  wire ddr4_sdram_reset_n;
  wire default_sysclk_300_clk_n;
  wire default_sysclk_300_clk_p;
  wire [3:0]enable_n;
  wire [3:0]enable_p;
  wire [0:0]epp_n;
  wire [0:0]epp_p;
  wire [0:0]ext_tp_n;
  wire [0:0]ext_tp_p;
  wire ext_trigger_in;
  wire [0:0]gt_rtl_grx_n;
  wire [0:0]gt_rtl_grx_p;
  wire [0:0]gt_rtl_gtx_n;
  wire [0:0]gt_rtl_gtx_p;
  wire [0:0]mgt_clk_sel;
  wire [3:0]pllmon_n;
  wire pllmon_out;
  wire [3:0]pllmon_p;
  wire [0:0]pwr_enable;
  wire [0:0]refclk_n;
  wire [0:0]refclk_p;
  wire reset;
  wire rs232_uart_rxd;
  wire rs232_uart_txd;
  wire [0:0]serclk_n;
  wire [0:0]serclk_p;
  wire [3:0]serdata_n;
  wire [3:0]serdata_p;
  wire [0:0]shutter_n;
  wire [0:0]shutter_p;
  wire spi_miso;
  wire spi_mosi;
  wire [0:0]spi_sclk_n;
  wire [0:0]spi_sclk_p;
  wire [2:0]spi_sel;
  wire [0:0]t0sync_n;
  wire [0:0]t0sync_p;
  wire [7:0]testpoints;
  wire timetag;
  wire user_prog_clock_clk_n;
  wire user_prog_clock_clk_p;

  design_1 design_1_i
       (.ASIC0_Clk_n(ASIC0_Clk_n),
        .ASIC0_Clk_p(ASIC0_Clk_p),
        .ASIC0_Data_n(ASIC0_Data_n),
        .ASIC0_Data_p(ASIC0_Data_p),
        .ASIC1_Clk_n(ASIC1_Clk_n),
        .ASIC1_Clk_p(ASIC1_Clk_p),
        .ASIC1_Data_n(ASIC1_Data_n),
        .ASIC1_Data_p(ASIC1_Data_p),
        .ASIC2_Clk_n(ASIC2_Clk_n),
        .ASIC2_Clk_p(ASIC2_Clk_p),
        .ASIC2_Data_n(ASIC2_Data_n),
        .ASIC2_Data_p(ASIC2_Data_p),
        .ASIC3_Clk_n(ASIC3_Clk_n),
        .ASIC3_Clk_p(ASIC3_Clk_p),
        .ASIC3_Data_n(ASIC3_Data_n),
        .ASIC3_Data_p(ASIC3_Data_p),
        .J35(J35),
        .asic_rst_n(asic_rst_n),
        .asic_rst_p(asic_rst_p),
        .ddr4_sdram_act_n(ddr4_sdram_act_n),
        .ddr4_sdram_adr(ddr4_sdram_adr),
        .ddr4_sdram_ba(ddr4_sdram_ba),
        .ddr4_sdram_bg(ddr4_sdram_bg),
        .ddr4_sdram_ck_c(ddr4_sdram_ck_c),
        .ddr4_sdram_ck_t(ddr4_sdram_ck_t),
        .ddr4_sdram_cke(ddr4_sdram_cke),
        .ddr4_sdram_cs_n(ddr4_sdram_cs_n),
        .ddr4_sdram_dm_n(ddr4_sdram_dm_n),
        .ddr4_sdram_dq(ddr4_sdram_dq),
        .ddr4_sdram_dqs_c(ddr4_sdram_dqs_c),
        .ddr4_sdram_dqs_t(ddr4_sdram_dqs_t),
        .ddr4_sdram_odt(ddr4_sdram_odt),
        .ddr4_sdram_reset_n(ddr4_sdram_reset_n),
        .default_sysclk_300_clk_n(default_sysclk_300_clk_n),
        .default_sysclk_300_clk_p(default_sysclk_300_clk_p),
        .enable_n(enable_n),
        .enable_p(enable_p),
        .epp_n(epp_n),
        .epp_p(epp_p),
        .ext_tp_n(ext_tp_n),
        .ext_tp_p(ext_tp_p),
        .ext_trigger_in(ext_trigger_in),
        .gt_rtl_grx_n(gt_rtl_grx_n),
        .gt_rtl_grx_p(gt_rtl_grx_p),
        .gt_rtl_gtx_n(gt_rtl_gtx_n),
        .gt_rtl_gtx_p(gt_rtl_gtx_p),
        .mgt_clk_sel(mgt_clk_sel),
        .pllmon_n(pllmon_n),
        .pllmon_out(pllmon_out),
        .pllmon_p(pllmon_p),
        .pwr_enable(pwr_enable),
        .refclk_n(refclk_n),
        .refclk_p(refclk_p),
        .reset(reset),
        .rs232_uart_rxd(rs232_uart_rxd),
        .rs232_uart_txd(rs232_uart_txd),
        .serclk_n(serclk_n),
        .serclk_p(serclk_p),
        .serdata_n(serdata_n),
        .serdata_p(serdata_p),
        .shutter_n(shutter_n),
        .shutter_p(shutter_p),
        .spi_miso(spi_miso),
        .spi_mosi(spi_mosi),
        .spi_sclk_n(spi_sclk_n),
        .spi_sclk_p(spi_sclk_p),
        .spi_sel(spi_sel),
        .t0sync_n(t0sync_n),
        .t0sync_p(t0sync_p),
        .testpoints(testpoints),
        .timetag(timetag),
        .user_prog_clock_clk_n(user_prog_clock_clk_n),
        .user_prog_clock_clk_p(user_prog_clock_clk_p));
endmodule
