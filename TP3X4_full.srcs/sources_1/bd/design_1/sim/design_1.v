//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
//Date        : Tue Sep  5 12:16:34 2023
//Host        : RIXLAB2018 running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=93,numReposBlks=92,numNonXlnxBlks=4,numHierBlks=1,maxHierDepth=1,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=5,numPkgbdBlks=0,bdsource=USER,da_axi4_cnt=25,da_board_cnt=13,da_clkrst_cnt=8,da_mb_cnt=1,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC0_DATA_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC0_DATA_N, CLK_DOMAIN design_1_ASIC0_Data_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC0_Data_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC0_DATA_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC0_DATA_P, CLK_DOMAIN design_1_ASIC0_Data_p, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC0_Data_p;
  input ASIC1_Clk_n;
  input ASIC1_Clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC1_DATA_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC1_DATA_N, CLK_DOMAIN design_1_ASIC1_Data_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC1_Data_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC1_DATA_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC1_DATA_P, CLK_DOMAIN design_1_ASIC1_Data_p, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC1_Data_p;
  input ASIC2_Clk_n;
  input ASIC2_Clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC2_DATA_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC2_DATA_N, CLK_DOMAIN design_1_ASIC2_Data_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC2_Data_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC2_DATA_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC2_DATA_P, CLK_DOMAIN design_1_ASIC2_Data_p, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC2_Data_p;
  input ASIC3_Clk_n;
  input ASIC3_Clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC3_DATA_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC3_DATA_N, CLK_DOMAIN design_1_ASIC3_Data_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC3_Data_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC3_DATA_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC3_DATA_P, CLK_DOMAIN design_1_ASIC3_Data_p, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input [7:0]ASIC3_Data_p;
  output [0:0]J35;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC_RST_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC_RST_N, CLK_DOMAIN design_1_obuf_spiclk_0_OBUF_DS_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]asic_rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.ASIC_RST_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.ASIC_RST_P, CLK_DOMAIN design_1_obuf_spiclk_0_OBUF_DS_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]asic_rst_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram ACT_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ddr4_sdram, AXI_ARBITRATION_SCHEME RD_PRI_REG, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 17, CAS_WRITE_LATENCY 12, CS_ENABLED true, CUSTOM_PARTS no_file_loaded, DATA_MASK_ENABLED DM_NO_DBI, DATA_WIDTH 64, MEMORY_PART MT40A256M16LY-062E, MEMORY_TYPE Components, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 833" *) output ddr4_sdram_act_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram ADR" *) output [16:0]ddr4_sdram_adr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram BA" *) output [1:0]ddr4_sdram_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram BG" *) output ddr4_sdram_bg;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram CK_C" *) output ddr4_sdram_ck_c;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram CK_T" *) output ddr4_sdram_ck_t;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram CKE" *) output ddr4_sdram_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram CS_N" *) output ddr4_sdram_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram DM_N" *) inout [7:0]ddr4_sdram_dm_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram DQ" *) inout [63:0]ddr4_sdram_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram DQS_C" *) inout [7:0]ddr4_sdram_dqs_c;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram DQS_T" *) inout [7:0]ddr4_sdram_dqs_t;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram ODT" *) output ddr4_sdram_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddr4:1.0 ddr4_sdram RESET_N" *) output ddr4_sdram_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 default_sysclk_300 CLK_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME default_sysclk_300, CAN_DEBUG false, FREQ_HZ 300000000" *) input default_sysclk_300_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 default_sysclk_300 CLK_P" *) input default_sysclk_300_clk_p;
  output [3:0]enable_n;
  output [3:0]enable_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.EPP_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.EPP_N, CLK_DOMAIN design_1_obuf_asic_rst_0_OBUF_DS_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]epp_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.EPP_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.EPP_P, CLK_DOMAIN design_1_obuf_asic_rst_0_OBUF_DS_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]epp_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.EXT_TP_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.EXT_TP_N, CLK_DOMAIN design_1_obuf_epp_0_OBUF_DS_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]ext_tp_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.EXT_TP_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.EXT_TP_P, CLK_DOMAIN design_1_obuf_epp_0_OBUF_DS_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]ext_tp_p;
  input ext_trigger_in;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_rtl GRX_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME gt_rtl, CAN_DEBUG false" *) input [0:0]gt_rtl_grx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_rtl GRX_P" *) input [0:0]gt_rtl_grx_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_rtl GTX_N" *) output [0:0]gt_rtl_gtx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 gt_rtl GTX_P" *) output [0:0]gt_rtl_gtx_p;
  output [0:0]mgt_clk_sel;
  input [3:0]pllmon_n;
  output pllmon_out;
  input [3:0]pllmon_p;
  output [0:0]pwr_enable;
  output [0:0]refclk_n;
  output [0:0]refclk_p;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input reset;
  (* X_INTERFACE_INFO = "xilinx.com:interface:uart:1.0 rs232_uart RxD" *) input rs232_uart_rxd;
  (* X_INTERFACE_INFO = "xilinx.com:interface:uart:1.0 rs232_uart TxD" *) output rs232_uart_txd;
  output [0:0]serclk_n;
  output [0:0]serclk_p;
  output [3:0]serdata_n;
  output [3:0]serdata_p;
  output [0:0]shutter_n;
  output [0:0]shutter_p;
  input spi_miso;
  output spi_mosi;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.SPI_SCLK_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.SPI_SCLK_N, CLK_DOMAIN design_1_obuf_shutter_1_OBUF_DS_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]spi_sclk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.SPI_SCLK_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.SPI_SCLK_P, CLK_DOMAIN design_1_obuf_shutter_1_OBUF_DS_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]spi_sclk_p;
  output [2:0]spi_sel;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.T0SYNC_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.T0SYNC_N, CLK_DOMAIN design_1_obuf_shutter_2_OBUF_DS_N, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]t0sync_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.T0SYNC_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.T0SYNC_P, CLK_DOMAIN design_1_obuf_shutter_2_OBUF_DS_P, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) output [0:0]t0sync_p;
  output [7:0]testpoints;
  input timetag;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 user_prog_clock CLK_N" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME user_prog_clock, CAN_DEBUG false, FREQ_HZ 156250000" *) input user_prog_clock_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 user_prog_clock CLK_P" *) input user_prog_clock_clk_p;

  wire ASIC0_Clk_n_1;
  wire ASIC0_Clk_p_1;
  wire ASIC1_Clk_n_1;
  wire ASIC1_Clk_p_1;
  wire [7:0]ASIC1_Data_n_1;
  wire [7:0]ASIC1_Data_p_1;
  wire ASIC2_Clk_n_1;
  wire ASIC2_Clk_p_1;
  wire [7:0]ASIC2_Data_n_1;
  wire [7:0]ASIC2_Data_p_1;
  wire ASIC3_Clk_n_1;
  wire ASIC3_Clk_p_1;
  wire [7:0]ASIC3_Data_n_1;
  wire [7:0]ASIC3_Data_p_1;
  wire [7:0]IBUF_DS_N_0_1;
  wire [7:0]IBUF_DS_P_0_1;
  wire Net;
  wire [63:0]TP3X4_datarx_0_axis_TDATA;
  wire TP3X4_datarx_0_axis_TLAST;
  wire TP3X4_datarx_0_axis_TREADY;
  wire TP3X4_datarx_0_axis_TVALID;
  wire TP3X4_datarx_0_hold_ET;
  wire TP3X4_datarx_0_hold_ET1;
  wire [7:0]TP3X4_datarx_0_testpoints;
  wire [63:0]TP3X4_datarx_1_axis_TDATA;
  wire TP3X4_datarx_1_axis_TLAST;
  wire TP3X4_datarx_1_axis_TREADY;
  wire TP3X4_datarx_1_axis_TVALID;
  wire TP3X4_datarx_1_hold_ET;
  wire [7:0]TP3X4_datarx_1_testpoints;
  wire [63:0]TP3X4_datarx_2_axis_TDATA;
  wire TP3X4_datarx_2_axis_TLAST;
  wire TP3X4_datarx_2_axis_TREADY;
  wire TP3X4_datarx_2_axis_TVALID;
  wire TP3X4_datarx_2_hold_ET;
  wire [7:0]TP3X4_datarx_2_testpoints;
  wire [63:0]TP3X4_datarx_3_axis_TDATA;
  wire TP3X4_datarx_3_axis_TLAST;
  wire TP3X4_datarx_3_axis_TREADY;
  wire TP3X4_datarx_3_axis_TVALID;
  wire TP3X4_datarx_3_hold_ET;
  wire [7:0]TP3X4_datarx_3_testpoints;
  wire [31:0]axi_fifo_mm_s_1_AXI_STR_TXD_TDATA;
  wire [3:0]axi_fifo_mm_s_1_AXI_STR_TXD_TKEEP;
  wire axi_fifo_mm_s_1_AXI_STR_TXD_TLAST;
  wire axi_fifo_mm_s_1_AXI_STR_TXD_TREADY;
  wire axi_fifo_mm_s_1_AXI_STR_TXD_TVALID;
  wire axi_fifo_mm_s_1_s2mm_prmry_reset_out_n;
  wire [31:0]axi_gpio_0_gpio2_io_o;
  wire [31:0]axi_gpio_0_gpio_io_o;
  wire axi_intc_0_interrupt_INTERRUPT;
  wire axi_quad_spi_0_io0_o;
  wire axi_quad_spi_0_sck_o;
  wire [7:0]axi_quad_spi_0_ss_o;
  wire [30:0]axi_smc_M00_AXI_ARADDR;
  wire [1:0]axi_smc_M00_AXI_ARBURST;
  wire [3:0]axi_smc_M00_AXI_ARCACHE;
  wire [7:0]axi_smc_M00_AXI_ARLEN;
  wire [0:0]axi_smc_M00_AXI_ARLOCK;
  wire [2:0]axi_smc_M00_AXI_ARPROT;
  wire [3:0]axi_smc_M00_AXI_ARQOS;
  wire axi_smc_M00_AXI_ARREADY;
  wire [2:0]axi_smc_M00_AXI_ARSIZE;
  wire axi_smc_M00_AXI_ARVALID;
  wire [30:0]axi_smc_M00_AXI_AWADDR;
  wire [1:0]axi_smc_M00_AXI_AWBURST;
  wire [3:0]axi_smc_M00_AXI_AWCACHE;
  wire [7:0]axi_smc_M00_AXI_AWLEN;
  wire [0:0]axi_smc_M00_AXI_AWLOCK;
  wire [2:0]axi_smc_M00_AXI_AWPROT;
  wire [3:0]axi_smc_M00_AXI_AWQOS;
  wire axi_smc_M00_AXI_AWREADY;
  wire [2:0]axi_smc_M00_AXI_AWSIZE;
  wire axi_smc_M00_AXI_AWVALID;
  wire axi_smc_M00_AXI_BREADY;
  wire [1:0]axi_smc_M00_AXI_BRESP;
  wire axi_smc_M00_AXI_BVALID;
  wire [511:0]axi_smc_M00_AXI_RDATA;
  wire axi_smc_M00_AXI_RLAST;
  wire axi_smc_M00_AXI_RREADY;
  wire [1:0]axi_smc_M00_AXI_RRESP;
  wire axi_smc_M00_AXI_RVALID;
  wire [511:0]axi_smc_M00_AXI_WDATA;
  wire axi_smc_M00_AXI_WLAST;
  wire axi_smc_M00_AXI_WREADY;
  wire [63:0]axi_smc_M00_AXI_WSTRB;
  wire axi_smc_M00_AXI_WVALID;
  wire [3:0]axi_smc_M01_AXI_ARADDR;
  wire [2:0]axi_smc_M01_AXI_ARPROT;
  wire axi_smc_M01_AXI_ARREADY;
  wire axi_smc_M01_AXI_ARVALID;
  wire [3:0]axi_smc_M01_AXI_AWADDR;
  wire [2:0]axi_smc_M01_AXI_AWPROT;
  wire axi_smc_M01_AXI_AWREADY;
  wire axi_smc_M01_AXI_AWVALID;
  wire axi_smc_M01_AXI_BREADY;
  wire [1:0]axi_smc_M01_AXI_BRESP;
  wire axi_smc_M01_AXI_BVALID;
  wire [31:0]axi_smc_M01_AXI_RDATA;
  wire axi_smc_M01_AXI_RREADY;
  wire [1:0]axi_smc_M01_AXI_RRESP;
  wire axi_smc_M01_AXI_RVALID;
  wire [31:0]axi_smc_M01_AXI_WDATA;
  wire axi_smc_M01_AXI_WREADY;
  wire [3:0]axi_smc_M01_AXI_WSTRB;
  wire axi_smc_M01_AXI_WVALID;
  wire [3:0]axi_smc_M02_AXI_ARADDR;
  wire [2:0]axi_smc_M02_AXI_ARPROT;
  wire axi_smc_M02_AXI_ARREADY;
  wire axi_smc_M02_AXI_ARVALID;
  wire [3:0]axi_smc_M02_AXI_AWADDR;
  wire [2:0]axi_smc_M02_AXI_AWPROT;
  wire axi_smc_M02_AXI_AWREADY;
  wire axi_smc_M02_AXI_AWVALID;
  wire axi_smc_M02_AXI_BREADY;
  wire [1:0]axi_smc_M02_AXI_BRESP;
  wire axi_smc_M02_AXI_BVALID;
  wire [31:0]axi_smc_M02_AXI_RDATA;
  wire axi_smc_M02_AXI_RREADY;
  wire [1:0]axi_smc_M02_AXI_RRESP;
  wire axi_smc_M02_AXI_RVALID;
  wire [31:0]axi_smc_M02_AXI_WDATA;
  wire axi_smc_M02_AXI_WREADY;
  wire [3:0]axi_smc_M02_AXI_WSTRB;
  wire axi_smc_M02_AXI_WVALID;
  wire [31:0]axi_smc_M03_AXI_ARADDR;
  wire axi_smc_M03_AXI_ARREADY;
  wire axi_smc_M03_AXI_ARVALID;
  wire [31:0]axi_smc_M03_AXI_AWADDR;
  wire axi_smc_M03_AXI_AWREADY;
  wire axi_smc_M03_AXI_AWVALID;
  wire axi_smc_M03_AXI_BREADY;
  wire [1:0]axi_smc_M03_AXI_BRESP;
  wire axi_smc_M03_AXI_BVALID;
  wire [31:0]axi_smc_M03_AXI_RDATA;
  wire axi_smc_M03_AXI_RREADY;
  wire [1:0]axi_smc_M03_AXI_RRESP;
  wire axi_smc_M03_AXI_RVALID;
  wire [31:0]axi_smc_M03_AXI_WDATA;
  wire axi_smc_M03_AXI_WREADY;
  wire [3:0]axi_smc_M03_AXI_WSTRB;
  wire axi_smc_M03_AXI_WVALID;
  wire [5:0]axi_smc_M04_AXI_ARADDR;
  wire [2:0]axi_smc_M04_AXI_ARPROT;
  wire axi_smc_M04_AXI_ARREADY;
  wire axi_smc_M04_AXI_ARVALID;
  wire [5:0]axi_smc_M04_AXI_AWADDR;
  wire [2:0]axi_smc_M04_AXI_AWPROT;
  wire axi_smc_M04_AXI_AWREADY;
  wire axi_smc_M04_AXI_AWVALID;
  wire axi_smc_M04_AXI_BREADY;
  wire [1:0]axi_smc_M04_AXI_BRESP;
  wire axi_smc_M04_AXI_BVALID;
  wire [31:0]axi_smc_M04_AXI_RDATA;
  wire axi_smc_M04_AXI_RREADY;
  wire [1:0]axi_smc_M04_AXI_RRESP;
  wire axi_smc_M04_AXI_RVALID;
  wire [31:0]axi_smc_M04_AXI_WDATA;
  wire axi_smc_M04_AXI_WREADY;
  wire [3:0]axi_smc_M04_AXI_WSTRB;
  wire axi_smc_M04_AXI_WVALID;
  wire [5:0]axi_smc_M05_AXI_ARADDR;
  wire [2:0]axi_smc_M05_AXI_ARPROT;
  wire axi_smc_M05_AXI_ARREADY;
  wire axi_smc_M05_AXI_ARVALID;
  wire [5:0]axi_smc_M05_AXI_AWADDR;
  wire [2:0]axi_smc_M05_AXI_AWPROT;
  wire axi_smc_M05_AXI_AWREADY;
  wire axi_smc_M05_AXI_AWVALID;
  wire axi_smc_M05_AXI_BREADY;
  wire [1:0]axi_smc_M05_AXI_BRESP;
  wire axi_smc_M05_AXI_BVALID;
  wire [31:0]axi_smc_M05_AXI_RDATA;
  wire axi_smc_M05_AXI_RREADY;
  wire [1:0]axi_smc_M05_AXI_RRESP;
  wire axi_smc_M05_AXI_RVALID;
  wire [31:0]axi_smc_M05_AXI_WDATA;
  wire axi_smc_M05_AXI_WREADY;
  wire [3:0]axi_smc_M05_AXI_WSTRB;
  wire axi_smc_M05_AXI_WVALID;
  wire [31:0]axi_smc_M06_AXI_ARADDR;
  wire axi_smc_M06_AXI_ARREADY;
  wire axi_smc_M06_AXI_ARVALID;
  wire [31:0]axi_smc_M06_AXI_AWADDR;
  wire axi_smc_M06_AXI_AWREADY;
  wire axi_smc_M06_AXI_AWVALID;
  wire axi_smc_M06_AXI_BREADY;
  wire [1:0]axi_smc_M06_AXI_BRESP;
  wire axi_smc_M06_AXI_BVALID;
  wire [31:0]axi_smc_M06_AXI_RDATA;
  wire axi_smc_M06_AXI_RREADY;
  wire [1:0]axi_smc_M06_AXI_RRESP;
  wire axi_smc_M06_AXI_RVALID;
  wire [31:0]axi_smc_M06_AXI_WDATA;
  wire axi_smc_M06_AXI_WREADY;
  wire [3:0]axi_smc_M06_AXI_WSTRB;
  wire axi_smc_M06_AXI_WVALID;
  wire [5:0]axi_smc_M07_AXI_ARADDR;
  wire [2:0]axi_smc_M07_AXI_ARPROT;
  wire axi_smc_M07_AXI_ARREADY;
  wire axi_smc_M07_AXI_ARVALID;
  wire [5:0]axi_smc_M07_AXI_AWADDR;
  wire [2:0]axi_smc_M07_AXI_AWPROT;
  wire axi_smc_M07_AXI_AWREADY;
  wire axi_smc_M07_AXI_AWVALID;
  wire axi_smc_M07_AXI_BREADY;
  wire [1:0]axi_smc_M07_AXI_BRESP;
  wire axi_smc_M07_AXI_BVALID;
  wire [31:0]axi_smc_M07_AXI_RDATA;
  wire axi_smc_M07_AXI_RREADY;
  wire [1:0]axi_smc_M07_AXI_RRESP;
  wire axi_smc_M07_AXI_RVALID;
  wire [31:0]axi_smc_M07_AXI_WDATA;
  wire axi_smc_M07_AXI_WREADY;
  wire [3:0]axi_smc_M07_AXI_WSTRB;
  wire axi_smc_M07_AXI_WVALID;
  wire [5:0]axi_smc_M08_AXI_ARADDR;
  wire [2:0]axi_smc_M08_AXI_ARPROT;
  wire axi_smc_M08_AXI_ARREADY;
  wire axi_smc_M08_AXI_ARVALID;
  wire [5:0]axi_smc_M08_AXI_AWADDR;
  wire [2:0]axi_smc_M08_AXI_AWPROT;
  wire axi_smc_M08_AXI_AWREADY;
  wire axi_smc_M08_AXI_AWVALID;
  wire axi_smc_M08_AXI_BREADY;
  wire [1:0]axi_smc_M08_AXI_BRESP;
  wire axi_smc_M08_AXI_BVALID;
  wire [31:0]axi_smc_M08_AXI_RDATA;
  wire axi_smc_M08_AXI_RREADY;
  wire [1:0]axi_smc_M08_AXI_RRESP;
  wire axi_smc_M08_AXI_RVALID;
  wire [31:0]axi_smc_M08_AXI_WDATA;
  wire axi_smc_M08_AXI_WREADY;
  wire [3:0]axi_smc_M08_AXI_WSTRB;
  wire axi_smc_M08_AXI_WVALID;
  wire [3:0]axi_smc_M09_AXI_ARADDR;
  wire axi_smc_M09_AXI_ARREADY;
  wire axi_smc_M09_AXI_ARVALID;
  wire [3:0]axi_smc_M09_AXI_AWADDR;
  wire axi_smc_M09_AXI_AWREADY;
  wire axi_smc_M09_AXI_AWVALID;
  wire axi_smc_M09_AXI_BREADY;
  wire [1:0]axi_smc_M09_AXI_BRESP;
  wire axi_smc_M09_AXI_BVALID;
  wire [31:0]axi_smc_M09_AXI_RDATA;
  wire axi_smc_M09_AXI_RREADY;
  wire [1:0]axi_smc_M09_AXI_RRESP;
  wire axi_smc_M09_AXI_RVALID;
  wire [31:0]axi_smc_M09_AXI_WDATA;
  wire axi_smc_M09_AXI_WREADY;
  wire [3:0]axi_smc_M09_AXI_WSTRB;
  wire axi_smc_M09_AXI_WVALID;
  wire [8:0]axi_smc_M10_AXI_ARADDR;
  wire axi_smc_M10_AXI_ARREADY;
  wire axi_smc_M10_AXI_ARVALID;
  wire [8:0]axi_smc_M10_AXI_AWADDR;
  wire axi_smc_M10_AXI_AWREADY;
  wire axi_smc_M10_AXI_AWVALID;
  wire axi_smc_M10_AXI_BREADY;
  wire [1:0]axi_smc_M10_AXI_BRESP;
  wire axi_smc_M10_AXI_BVALID;
  wire [31:0]axi_smc_M10_AXI_RDATA;
  wire axi_smc_M10_AXI_RREADY;
  wire [1:0]axi_smc_M10_AXI_RRESP;
  wire axi_smc_M10_AXI_RVALID;
  wire [31:0]axi_smc_M10_AXI_WDATA;
  wire axi_smc_M10_AXI_WREADY;
  wire [3:0]axi_smc_M10_AXI_WSTRB;
  wire axi_smc_M10_AXI_WVALID;
  wire [6:0]axi_smc_M11_AXI_ARADDR;
  wire axi_smc_M11_AXI_ARREADY;
  wire axi_smc_M11_AXI_ARVALID;
  wire [6:0]axi_smc_M11_AXI_AWADDR;
  wire axi_smc_M11_AXI_AWREADY;
  wire axi_smc_M11_AXI_AWVALID;
  wire axi_smc_M11_AXI_BREADY;
  wire [1:0]axi_smc_M11_AXI_BRESP;
  wire axi_smc_M11_AXI_BVALID;
  wire [31:0]axi_smc_M11_AXI_RDATA;
  wire axi_smc_M11_AXI_RREADY;
  wire [1:0]axi_smc_M11_AXI_RRESP;
  wire axi_smc_M11_AXI_RVALID;
  wire [31:0]axi_smc_M11_AXI_WDATA;
  wire axi_smc_M11_AXI_WREADY;
  wire [3:0]axi_smc_M11_AXI_WSTRB;
  wire axi_smc_M11_AXI_WVALID;
  wire [4:0]axi_smc_M12_AXI_ARADDR;
  wire axi_smc_M12_AXI_ARREADY;
  wire axi_smc_M12_AXI_ARVALID;
  wire [4:0]axi_smc_M12_AXI_AWADDR;
  wire axi_smc_M12_AXI_AWREADY;
  wire axi_smc_M12_AXI_AWVALID;
  wire axi_smc_M12_AXI_BREADY;
  wire [1:0]axi_smc_M12_AXI_BRESP;
  wire axi_smc_M12_AXI_BVALID;
  wire [31:0]axi_smc_M12_AXI_RDATA;
  wire axi_smc_M12_AXI_RREADY;
  wire [1:0]axi_smc_M12_AXI_RRESP;
  wire axi_smc_M12_AXI_RVALID;
  wire [31:0]axi_smc_M12_AXI_WDATA;
  wire axi_smc_M12_AXI_WREADY;
  wire [3:0]axi_smc_M12_AXI_WSTRB;
  wire axi_smc_M12_AXI_WVALID;
  wire [12:0]axi_smc_M13_AXI_ARADDR;
  wire axi_smc_M13_AXI_ARREADY;
  wire axi_smc_M13_AXI_ARVALID;
  wire [12:0]axi_smc_M13_AXI_AWADDR;
  wire axi_smc_M13_AXI_AWREADY;
  wire axi_smc_M13_AXI_AWVALID;
  wire axi_smc_M13_AXI_BREADY;
  wire [1:0]axi_smc_M13_AXI_BRESP;
  wire axi_smc_M13_AXI_BVALID;
  wire [31:0]axi_smc_M13_AXI_RDATA;
  wire axi_smc_M13_AXI_RREADY;
  wire [1:0]axi_smc_M13_AXI_RRESP;
  wire axi_smc_M13_AXI_RVALID;
  wire [31:0]axi_smc_M13_AXI_WDATA;
  wire axi_smc_M13_AXI_WREADY;
  wire [3:0]axi_smc_M13_AXI_WSTRB;
  wire axi_smc_M13_AXI_WVALID;
  wire [8:0]axi_smc_M14_AXI_ARADDR;
  wire axi_smc_M14_AXI_ARREADY;
  wire axi_smc_M14_AXI_ARVALID;
  wire [8:0]axi_smc_M14_AXI_AWADDR;
  wire axi_smc_M14_AXI_AWREADY;
  wire axi_smc_M14_AXI_AWVALID;
  wire axi_smc_M14_AXI_BREADY;
  wire [1:0]axi_smc_M14_AXI_BRESP;
  wire axi_smc_M14_AXI_BVALID;
  wire [31:0]axi_smc_M14_AXI_RDATA;
  wire axi_smc_M14_AXI_RREADY;
  wire [1:0]axi_smc_M14_AXI_RRESP;
  wire axi_smc_M14_AXI_RVALID;
  wire [31:0]axi_smc_M14_AXI_WDATA;
  wire axi_smc_M14_AXI_WREADY;
  wire [3:0]axi_smc_M14_AXI_WSTRB;
  wire axi_smc_M14_AXI_WVALID;
  wire axi_timer_0_interrupt;
  wire axi_uartlite_0_UART_RxD;
  wire axi_uartlite_0_UART_TxD;
  wire [63:0]axis_dwidth_converter_0_M_AXIS_TDATA;
  wire [7:0]axis_dwidth_converter_0_M_AXIS_TKEEP;
  wire axis_dwidth_converter_0_M_AXIS_TLAST;
  wire axis_dwidth_converter_0_M_AXIS_TREADY;
  wire axis_dwidth_converter_0_M_AXIS_TVALID;
  wire [31:0]axis_dwidth_converter_1_M_AXIS_TDATA;
  wire [3:0]axis_dwidth_converter_1_M_AXIS_TKEEP;
  wire axis_dwidth_converter_1_M_AXIS_TLAST;
  wire axis_dwidth_converter_1_M_AXIS_TREADY;
  wire axis_dwidth_converter_1_M_AXIS_TVALID;
  wire [63:0]axis_switch_0_M00_AXIS_TDATA;
  wire [7:0]axis_switch_0_M00_AXIS_TKEEP;
  wire [0:0]axis_switch_0_M00_AXIS_TLAST;
  wire axis_switch_0_M00_AXIS_TREADY;
  wire [0:0]axis_switch_0_M00_AXIS_TVALID;
  wire [4:0]axis_switch_0_s_decode_err;
  wire [63:0]cc_fifo_2_M_AXIS_TDATA;
  wire [7:0]cc_fifo_2_M_AXIS_TKEEP;
  wire cc_fifo_2_M_AXIS_TLAST;
  wire [4:4]cc_fifo_2_M_AXIS_TREADY;
  wire [3:0]cc_fifo_2_M_AXIS_TUSER;
  wire cc_fifo_2_M_AXIS_TVALID;
  wire [63:0]cc_fifo_3_M_AXIS_TDATA;
  wire [7:0]cc_fifo_3_M_AXIS_TKEEP;
  wire cc_fifo_3_M_AXIS_TLAST;
  wire cc_fifo_3_M_AXIS_TREADY;
  wire cc_fifo_3_M_AXIS_TVALID;
  wire clk_wiz_0_clk_out1;
  wire clk_wiz_0_clk_out2;
  wire clk_wiz_0_clk_out3;
  wire clk_wiz_0_clk_out4;
  wire [3:0]command_mux_0_enable_n;
  wire [3:0]command_mux_0_enable_p;
  wire [3:0]command_mux_0_serdata_n;
  wire [3:0]command_mux_0_serdata_p;
  wire [63:0]core_buffer_0_M_AXIS_TDATA;
  wire [7:0]core_buffer_0_M_AXIS_TKEEP;
  wire core_buffer_0_M_AXIS_TLAST;
  wire [0:0]core_buffer_0_M_AXIS_TREADY;
  wire core_buffer_0_M_AXIS_TVALID;
  wire [63:0]core_buffer_1_M_AXIS_TDATA;
  wire [7:0]core_buffer_1_M_AXIS_TKEEP;
  wire core_buffer_1_M_AXIS_TLAST;
  wire [1:1]core_buffer_1_M_AXIS_TREADY;
  wire core_buffer_1_M_AXIS_TVALID;
  wire [63:0]core_buffer_2_M_AXIS_TDATA;
  wire [7:0]core_buffer_2_M_AXIS_TKEEP;
  wire core_buffer_2_M_AXIS_TLAST;
  wire [2:2]core_buffer_2_M_AXIS_TREADY;
  wire core_buffer_2_M_AXIS_TVALID;
  wire [63:0]core_buffer_3_M_AXIS_TDATA;
  wire [7:0]core_buffer_3_M_AXIS_TKEEP;
  wire core_buffer_3_M_AXIS_TLAST;
  wire [3:3]core_buffer_3_M_AXIS_TREADY;
  wire core_buffer_3_M_AXIS_TVALID;
  wire [7:0]databuf_1_IBUF_OUT;
  wire [7:0]databuf_2_IBUF_OUT;
  wire [7:0]databuf_3_IBUF_OUT;
  wire [0:0]dataclkbuf_0_IBUF_OUT;
  wire [7:0]dataclkbuf_1_IBUF_OUT;
  wire [0:0]dataclkbuf_1_IBUF_OUT1;
  wire [0:0]dataclkbuf_2_IBUF_OUT;
  wire [0:0]dataclkbuf_3_IBUF_OUT;
  wire ddr3_0_c0_ddr3_ui_clk;
  wire ddr4_0_C0_DDR4_ACT_N;
  wire [16:0]ddr4_0_C0_DDR4_ADR;
  wire [1:0]ddr4_0_C0_DDR4_BA;
  wire [0:0]ddr4_0_C0_DDR4_BG;
  wire [0:0]ddr4_0_C0_DDR4_CKE;
  wire [0:0]ddr4_0_C0_DDR4_CK_C;
  wire [0:0]ddr4_0_C0_DDR4_CK_T;
  wire [0:0]ddr4_0_C0_DDR4_CS_N;
  wire [7:0]ddr4_0_C0_DDR4_DM_N;
  wire [63:0]ddr4_0_C0_DDR4_DQ;
  wire [7:0]ddr4_0_C0_DDR4_DQS_C;
  wire [7:0]ddr4_0_C0_DDR4_DQS_T;
  wire [0:0]ddr4_0_C0_DDR4_ODT;
  wire ddr4_0_C0_DDR4_RESET_N;
  wire ddr4_0_addn_ui_clkout2;
  wire ddr4_0_c0_ddr4_ui_clk;
  wire default_sysclk_300_1_CLK_N;
  wire default_sysclk_300_1_CLK_P;
  wire [2:0]eight_3_encode_0_dout;
  wire [41:0]elapsed_time_0_elapsed_time;
  wire ext_trigger_in_0_1;
  wire [2:0]gpio_slice_10_9_Dout;
  wire [0:0]gpio_slice_13_Dout;
  wire [0:0]gpio_slice_14_Dout;
  wire [0:0]gpio_slice_15_Dout;
  wire [1:0]gpio_slice_17_16_Dout;
  wire [0:0]gpio_slice_1_Dout;
  wire [7:0]gpio_slice_25_18_Dout;
  wire [0:0]gpio_slice_26_Dout;
  wire [0:0]gpio_slice_27_Dout;
  wire [0:0]gpio_slice_2_Dout;
  wire [0:0]gpio_slice_3_Dout1;
  wire [4:0]gpio_slice_4_Dout;
  wire [0:0]gpio_slice_9_Dout;
  wire [3:0]in_n_0_1;
  wire [3:0]in_p_0_1;
  wire io1_i_0_1;
  wire [0:0]logic_one_dout;
  wire mdm_1_debug_sys_rst;
  wire [31:0]microblaze_0_M_AXI_DC_ARADDR;
  wire [1:0]microblaze_0_M_AXI_DC_ARBURST;
  wire [3:0]microblaze_0_M_AXI_DC_ARCACHE;
  wire [7:0]microblaze_0_M_AXI_DC_ARLEN;
  wire microblaze_0_M_AXI_DC_ARLOCK;
  wire [2:0]microblaze_0_M_AXI_DC_ARPROT;
  wire [3:0]microblaze_0_M_AXI_DC_ARQOS;
  wire microblaze_0_M_AXI_DC_ARREADY;
  wire [2:0]microblaze_0_M_AXI_DC_ARSIZE;
  wire microblaze_0_M_AXI_DC_ARVALID;
  wire [31:0]microblaze_0_M_AXI_DC_AWADDR;
  wire [1:0]microblaze_0_M_AXI_DC_AWBURST;
  wire [3:0]microblaze_0_M_AXI_DC_AWCACHE;
  wire [7:0]microblaze_0_M_AXI_DC_AWLEN;
  wire microblaze_0_M_AXI_DC_AWLOCK;
  wire [2:0]microblaze_0_M_AXI_DC_AWPROT;
  wire [3:0]microblaze_0_M_AXI_DC_AWQOS;
  wire microblaze_0_M_AXI_DC_AWREADY;
  wire [2:0]microblaze_0_M_AXI_DC_AWSIZE;
  wire microblaze_0_M_AXI_DC_AWVALID;
  wire microblaze_0_M_AXI_DC_BREADY;
  wire [1:0]microblaze_0_M_AXI_DC_BRESP;
  wire microblaze_0_M_AXI_DC_BVALID;
  wire [31:0]microblaze_0_M_AXI_DC_RDATA;
  wire microblaze_0_M_AXI_DC_RLAST;
  wire microblaze_0_M_AXI_DC_RREADY;
  wire [1:0]microblaze_0_M_AXI_DC_RRESP;
  wire microblaze_0_M_AXI_DC_RVALID;
  wire [31:0]microblaze_0_M_AXI_DC_WDATA;
  wire microblaze_0_M_AXI_DC_WLAST;
  wire microblaze_0_M_AXI_DC_WREADY;
  wire [3:0]microblaze_0_M_AXI_DC_WSTRB;
  wire microblaze_0_M_AXI_DC_WVALID;
  wire [31:0]microblaze_0_M_AXI_DP_ARADDR;
  wire [2:0]microblaze_0_M_AXI_DP_ARPROT;
  wire microblaze_0_M_AXI_DP_ARREADY;
  wire microblaze_0_M_AXI_DP_ARVALID;
  wire [31:0]microblaze_0_M_AXI_DP_AWADDR;
  wire [2:0]microblaze_0_M_AXI_DP_AWPROT;
  wire microblaze_0_M_AXI_DP_AWREADY;
  wire microblaze_0_M_AXI_DP_AWVALID;
  wire microblaze_0_M_AXI_DP_BREADY;
  wire [1:0]microblaze_0_M_AXI_DP_BRESP;
  wire microblaze_0_M_AXI_DP_BVALID;
  wire [31:0]microblaze_0_M_AXI_DP_RDATA;
  wire microblaze_0_M_AXI_DP_RREADY;
  wire [1:0]microblaze_0_M_AXI_DP_RRESP;
  wire microblaze_0_M_AXI_DP_RVALID;
  wire [31:0]microblaze_0_M_AXI_DP_WDATA;
  wire microblaze_0_M_AXI_DP_WREADY;
  wire [3:0]microblaze_0_M_AXI_DP_WSTRB;
  wire microblaze_0_M_AXI_DP_WVALID;
  wire [31:0]microblaze_0_M_AXI_IC_ARADDR;
  wire [1:0]microblaze_0_M_AXI_IC_ARBURST;
  wire [3:0]microblaze_0_M_AXI_IC_ARCACHE;
  wire [7:0]microblaze_0_M_AXI_IC_ARLEN;
  wire microblaze_0_M_AXI_IC_ARLOCK;
  wire [2:0]microblaze_0_M_AXI_IC_ARPROT;
  wire [3:0]microblaze_0_M_AXI_IC_ARQOS;
  wire microblaze_0_M_AXI_IC_ARREADY;
  wire [2:0]microblaze_0_M_AXI_IC_ARSIZE;
  wire microblaze_0_M_AXI_IC_ARVALID;
  wire [31:0]microblaze_0_M_AXI_IC_RDATA;
  wire microblaze_0_M_AXI_IC_RLAST;
  wire microblaze_0_M_AXI_IC_RREADY;
  wire [1:0]microblaze_0_M_AXI_IC_RRESP;
  wire microblaze_0_M_AXI_IC_RVALID;
  wire microblaze_0_debug_CAPTURE;
  wire microblaze_0_debug_CLK;
  wire microblaze_0_debug_DISABLE;
  wire [0:7]microblaze_0_debug_REG_EN;
  wire microblaze_0_debug_RST;
  wire microblaze_0_debug_SHIFT;
  wire microblaze_0_debug_TDI;
  wire microblaze_0_debug_TDO;
  wire microblaze_0_debug_UPDATE;
  wire [0:31]microblaze_0_dlmb_1_ABUS;
  wire microblaze_0_dlmb_1_ADDRSTROBE;
  wire [0:3]microblaze_0_dlmb_1_BE;
  wire microblaze_0_dlmb_1_CE;
  wire [0:31]microblaze_0_dlmb_1_READDBUS;
  wire microblaze_0_dlmb_1_READSTROBE;
  wire microblaze_0_dlmb_1_READY;
  wire microblaze_0_dlmb_1_UE;
  wire microblaze_0_dlmb_1_WAIT;
  wire [0:31]microblaze_0_dlmb_1_WRITEDBUS;
  wire microblaze_0_dlmb_1_WRITESTROBE;
  wire [0:31]microblaze_0_ilmb_1_ABUS;
  wire microblaze_0_ilmb_1_ADDRSTROBE;
  wire microblaze_0_ilmb_1_CE;
  wire [0:31]microblaze_0_ilmb_1_READDBUS;
  wire microblaze_0_ilmb_1_READSTROBE;
  wire microblaze_0_ilmb_1_READY;
  wire microblaze_0_ilmb_1_UE;
  wire microblaze_0_ilmb_1_WAIT;
  wire [0:0]obuf_asic_rst_OBUF_DS_N;
  wire [0:0]obuf_asic_rst_OBUF_DS_P;
  wire [0:0]obuf_epp1_OBUF_DS_N;
  wire [0:0]obuf_epp1_OBUF_DS_P;
  wire [0:0]obuf_epp_OBUF_DS_N;
  wire [0:0]obuf_epp_OBUF_DS_P;
  wire [0:0]obuf_refclk_OBUF_DS_N;
  wire [0:0]obuf_refclk_OBUF_DS_P;
  wire [0:0]obuf_serclk_OBUF_DS_N;
  wire [0:0]obuf_serclk_OBUF_DS_P;
  wire [0:0]obuf_shutter_OBUF_DS_N;
  wire [0:0]obuf_shutter_OBUF_DS_P;
  wire [0:0]obuf_spiclk_OBUF_DS_N;
  wire [0:0]obuf_spiclk_OBUF_DS_P;
  wire [0:0]obuf_t0sync_OBUF_DS_N;
  wire [0:0]obuf_t0sync_OBUF_DS_P;
  wire pll_mon_mux_0_sig_out;
  wire reset_1;
  wire reset_sync_0_res_out_n;
  wire [0:0]rst_clk_wiz_1_100M_bus_struct_reset;
  wire rst_clk_wiz_1_100M_mb_reset;
  wire [0:0]rst_clk_wiz_1_100M_peripheral_aresetn;
  wire [0:0]rst_clk_wiz_1_100M_peripheral_reset;
  wire [0:0]rst_ddr4_0_100M_peripheral_aresetn;
  wire [1:0]slice_2_1_a_Dout;
  wire [1:0]slice_2_1_b_Dout;
  wire timepix3_command_out_0_data_enable_out;
  wire timepix3_command_out_0_refclk_40;
  wire timepix3_command_out_0_ser_clk_out;
  wire timepix3_command_out_0_serial_data_out;
  wire timepix_shutter_0_shutter;
  wire timepix_shutter_0_trigger_out;
  wire timetag_0_1;
  wire [63:0]transmit_fifo_M_AXIS_TDATA;
  wire [7:0]transmit_fifo_M_AXIS_TKEEP;
  wire transmit_fifo_M_AXIS_TLAST;
  wire transmit_fifo_M_AXIS_TREADY;
  wire transmit_fifo_M_AXIS_TVALID;
  wire user_prog_clock_1_CLK_N;
  wire user_prog_clock_1_CLK_P;
  wire [0:0]util_ds_buf_0_BUFG_O;
  wire util_reduced_logic_0_Res;
  wire [1:0]xlconcat_0_dout;
  wire [7:0]xlconcat_2_dout;
  wire [3:0]xlconcat_4_dout;
  wire [1:0]xlconcat_5_dout;
  wire [3:0]xlconcat_6_dout;
  wire [0:0]xlconstant_0_dout;
  wire [2:0]xlconstant_2_dout;
  wire [0:0]xlconstant_3_dout;
  wire [0:0]xlslice_0_Dout;
  wire [2:0]xlslice_0_Dout1;
  wire [7:0]xlslice_23_16_Dout;
  wire [7:0]xlslice_23_17_Dout;
  wire [7:0]xlslice_7_0_Dout;
  wire [7:0]xlslice_7_1_Dout;
  wire [63:0]xxv_ethernet_0_axis_rx_1_TDATA;
  wire [7:0]xxv_ethernet_0_axis_rx_1_TKEEP;
  wire xxv_ethernet_0_axis_rx_1_TLAST;
  wire xxv_ethernet_0_axis_rx_1_TUSER;
  wire xxv_ethernet_0_axis_rx_1_TVALID;
  wire [0:0]xxv_ethernet_0_gt_serial_port_GRX_N;
  wire [0:0]xxv_ethernet_0_gt_serial_port_GRX_P;
  wire [0:0]xxv_ethernet_0_gt_serial_port_GTX_N;
  wire [0:0]xxv_ethernet_0_gt_serial_port_GTX_P;
  wire xxv_ethernet_0_rx_clk_out_0;
  wire xxv_ethernet_0_tx_clk_out_1;
  wire xxv_ethernet_0_user_tx_reset_0;

  assign ASIC0_Clk_n_1 = ASIC0_Clk_n;
  assign ASIC0_Clk_p_1 = ASIC0_Clk_p;
  assign ASIC1_Clk_n_1 = ASIC1_Clk_n;
  assign ASIC1_Clk_p_1 = ASIC1_Clk_p;
  assign ASIC1_Data_n_1 = ASIC1_Data_n[7:0];
  assign ASIC1_Data_p_1 = ASIC1_Data_p[7:0];
  assign ASIC2_Clk_n_1 = ASIC2_Clk_n;
  assign ASIC2_Clk_p_1 = ASIC2_Clk_p;
  assign ASIC2_Data_n_1 = ASIC2_Data_n[7:0];
  assign ASIC2_Data_p_1 = ASIC2_Data_p[7:0];
  assign ASIC3_Clk_n_1 = ASIC3_Clk_n;
  assign ASIC3_Clk_p_1 = ASIC3_Clk_p;
  assign ASIC3_Data_n_1 = ASIC3_Data_n[7:0];
  assign ASIC3_Data_p_1 = ASIC3_Data_p[7:0];
  assign IBUF_DS_N_0_1 = ASIC0_Data_n[7:0];
  assign IBUF_DS_P_0_1 = ASIC0_Data_p[7:0];
  assign J35[0] = xlconstant_3_dout;
  assign asic_rst_n[0] = obuf_asic_rst_OBUF_DS_N;
  assign asic_rst_p[0] = obuf_asic_rst_OBUF_DS_P;
  assign axi_uartlite_0_UART_RxD = rs232_uart_rxd;
  assign ddr4_sdram_act_n = ddr4_0_C0_DDR4_ACT_N;
  assign ddr4_sdram_adr[16:0] = ddr4_0_C0_DDR4_ADR;
  assign ddr4_sdram_ba[1:0] = ddr4_0_C0_DDR4_BA;
  assign ddr4_sdram_bg = ddr4_0_C0_DDR4_BG;
  assign ddr4_sdram_ck_c = ddr4_0_C0_DDR4_CK_C;
  assign ddr4_sdram_ck_t = ddr4_0_C0_DDR4_CK_T;
  assign ddr4_sdram_cke = ddr4_0_C0_DDR4_CKE;
  assign ddr4_sdram_cs_n = ddr4_0_C0_DDR4_CS_N;
  assign ddr4_sdram_odt = ddr4_0_C0_DDR4_ODT;
  assign ddr4_sdram_reset_n = ddr4_0_C0_DDR4_RESET_N;
  assign default_sysclk_300_1_CLK_N = default_sysclk_300_clk_n;
  assign default_sysclk_300_1_CLK_P = default_sysclk_300_clk_p;
  assign enable_n[3:0] = command_mux_0_enable_n;
  assign enable_p[3:0] = command_mux_0_enable_p;
  assign epp_n[0] = obuf_epp_OBUF_DS_N;
  assign epp_p[0] = obuf_epp_OBUF_DS_P;
  assign ext_tp_n[0] = obuf_epp1_OBUF_DS_N;
  assign ext_tp_p[0] = obuf_epp1_OBUF_DS_P;
  assign ext_trigger_in_0_1 = ext_trigger_in;
  assign gt_rtl_gtx_n[0] = xxv_ethernet_0_gt_serial_port_GTX_N;
  assign gt_rtl_gtx_p[0] = xxv_ethernet_0_gt_serial_port_GTX_P;
  assign in_n_0_1 = pllmon_n[3:0];
  assign in_p_0_1 = pllmon_p[3:0];
  assign io1_i_0_1 = spi_miso;
  assign mgt_clk_sel[0] = xlconstant_0_dout;
  assign pllmon_out = pll_mon_mux_0_sig_out;
  assign pwr_enable[0] = gpio_slice_9_Dout;
  assign refclk_n[0] = obuf_refclk_OBUF_DS_N;
  assign refclk_p[0] = obuf_refclk_OBUF_DS_P;
  assign reset_1 = reset;
  assign rs232_uart_txd = axi_uartlite_0_UART_TxD;
  assign serclk_n[0] = obuf_serclk_OBUF_DS_N;
  assign serclk_p[0] = obuf_serclk_OBUF_DS_P;
  assign serdata_n[3:0] = command_mux_0_serdata_n;
  assign serdata_p[3:0] = command_mux_0_serdata_p;
  assign shutter_n[0] = obuf_shutter_OBUF_DS_N;
  assign shutter_p[0] = obuf_shutter_OBUF_DS_P;
  assign spi_mosi = axi_quad_spi_0_io0_o;
  assign spi_sclk_n[0] = obuf_spiclk_OBUF_DS_N;
  assign spi_sclk_p[0] = obuf_spiclk_OBUF_DS_P;
  assign spi_sel[2:0] = eight_3_encode_0_dout;
  assign t0sync_n[0] = obuf_t0sync_OBUF_DS_N;
  assign t0sync_p[0] = obuf_t0sync_OBUF_DS_P;
  assign testpoints[7:0] = xlconcat_2_dout;
  assign timetag_0_1 = timetag;
  assign user_prog_clock_1_CLK_N = user_prog_clock_clk_n;
  assign user_prog_clock_1_CLK_P = user_prog_clock_clk_p;
  assign xxv_ethernet_0_gt_serial_port_GRX_N = gt_rtl_grx_n[0];
  assign xxv_ethernet_0_gt_serial_port_GRX_P = gt_rtl_grx_p[0];
  design_1_TP3X4_datarx_0_0 TP3X4_datarx_0
       (.axis_clk(xxv_ethernet_0_tx_clk_out_1),
        .axis_tdata(TP3X4_datarx_0_axis_TDATA),
        .axis_tlast(TP3X4_datarx_0_axis_TLAST),
        .axis_tready(TP3X4_datarx_0_axis_TREADY),
        .axis_tvalid(TP3X4_datarx_0_axis_TVALID),
        .data_clk(dataclkbuf_0_IBUF_OUT),
        .global_timer_reset(reset_sync_0_res_out_n),
        .high_res_ET(elapsed_time_0_elapsed_time),
        .hold_ET(TP3X4_datarx_0_hold_ET1),
        .inhibit_pseudo_resp(gpio_slice_26_Dout),
        .max_UDP_pkt_time(gpio_slice_25_18_Dout),
        .pairmask(xlslice_7_0_Dout),
        .s00_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s00_axi_araddr(axi_smc_M05_AXI_ARADDR),
        .s00_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s00_axi_arprot(axi_smc_M05_AXI_ARPROT),
        .s00_axi_arready(axi_smc_M05_AXI_ARREADY),
        .s00_axi_arvalid(axi_smc_M05_AXI_ARVALID),
        .s00_axi_awaddr(axi_smc_M05_AXI_AWADDR),
        .s00_axi_awprot(axi_smc_M05_AXI_AWPROT),
        .s00_axi_awready(axi_smc_M05_AXI_AWREADY),
        .s00_axi_awvalid(axi_smc_M05_AXI_AWVALID),
        .s00_axi_bready(axi_smc_M05_AXI_BREADY),
        .s00_axi_bresp(axi_smc_M05_AXI_BRESP),
        .s00_axi_bvalid(axi_smc_M05_AXI_BVALID),
        .s00_axi_rdata(axi_smc_M05_AXI_RDATA),
        .s00_axi_rready(axi_smc_M05_AXI_RREADY),
        .s00_axi_rresp(axi_smc_M05_AXI_RRESP),
        .s00_axi_rvalid(axi_smc_M05_AXI_RVALID),
        .s00_axi_wdata(axi_smc_M05_AXI_WDATA),
        .s00_axi_wready(axi_smc_M05_AXI_WREADY),
        .s00_axi_wstrb(axi_smc_M05_AXI_WSTRB),
        .s00_axi_wvalid(axi_smc_M05_AXI_WVALID),
        .ser_data(dataclkbuf_1_IBUF_OUT),
        .shutter(timepix_shutter_0_shutter),
        .testpoints(TP3X4_datarx_0_testpoints),
        .timetag(timetag_0_1),
        .trigger(Net));
  design_1_TP3X4_datarx_0_1 TP3X4_datarx_1
       (.axis_clk(xxv_ethernet_0_tx_clk_out_1),
        .axis_tdata(TP3X4_datarx_1_axis_TDATA),
        .axis_tlast(TP3X4_datarx_1_axis_TLAST),
        .axis_tready(TP3X4_datarx_1_axis_TREADY),
        .axis_tvalid(TP3X4_datarx_1_axis_TVALID),
        .data_clk(dataclkbuf_1_IBUF_OUT1),
        .global_timer_reset(reset_sync_0_res_out_n),
        .high_res_ET(elapsed_time_0_elapsed_time),
        .hold_ET(TP3X4_datarx_1_hold_ET),
        .inhibit_pseudo_resp(gpio_slice_26_Dout),
        .max_UDP_pkt_time(gpio_slice_25_18_Dout),
        .pairmask(xlslice_7_1_Dout),
        .s00_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s00_axi_araddr(axi_smc_M07_AXI_ARADDR),
        .s00_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s00_axi_arprot(axi_smc_M07_AXI_ARPROT),
        .s00_axi_arready(axi_smc_M07_AXI_ARREADY),
        .s00_axi_arvalid(axi_smc_M07_AXI_ARVALID),
        .s00_axi_awaddr(axi_smc_M07_AXI_AWADDR),
        .s00_axi_awprot(axi_smc_M07_AXI_AWPROT),
        .s00_axi_awready(axi_smc_M07_AXI_AWREADY),
        .s00_axi_awvalid(axi_smc_M07_AXI_AWVALID),
        .s00_axi_bready(axi_smc_M07_AXI_BREADY),
        .s00_axi_bresp(axi_smc_M07_AXI_BRESP),
        .s00_axi_bvalid(axi_smc_M07_AXI_BVALID),
        .s00_axi_rdata(axi_smc_M07_AXI_RDATA),
        .s00_axi_rready(axi_smc_M07_AXI_RREADY),
        .s00_axi_rresp(axi_smc_M07_AXI_RRESP),
        .s00_axi_rvalid(axi_smc_M07_AXI_RVALID),
        .s00_axi_wdata(axi_smc_M07_AXI_WDATA),
        .s00_axi_wready(axi_smc_M07_AXI_WREADY),
        .s00_axi_wstrb(axi_smc_M07_AXI_WSTRB),
        .s00_axi_wvalid(axi_smc_M07_AXI_WVALID),
        .ser_data(databuf_1_IBUF_OUT),
        .shutter(timepix_shutter_0_shutter),
        .testpoints(TP3X4_datarx_1_testpoints),
        .timetag(timetag_0_1),
        .trigger(Net));
  design_1_TP3X4_datarx_1_0 TP3X4_datarx_2
       (.axis_clk(xxv_ethernet_0_tx_clk_out_1),
        .axis_tdata(TP3X4_datarx_2_axis_TDATA),
        .axis_tlast(TP3X4_datarx_2_axis_TLAST),
        .axis_tready(TP3X4_datarx_2_axis_TREADY),
        .axis_tvalid(TP3X4_datarx_2_axis_TVALID),
        .data_clk(dataclkbuf_2_IBUF_OUT),
        .global_timer_reset(reset_sync_0_res_out_n),
        .high_res_ET(elapsed_time_0_elapsed_time),
        .hold_ET(TP3X4_datarx_2_hold_ET),
        .inhibit_pseudo_resp(gpio_slice_26_Dout),
        .max_UDP_pkt_time(gpio_slice_25_18_Dout),
        .pairmask(xlslice_23_16_Dout),
        .s00_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s00_axi_araddr(axi_smc_M08_AXI_ARADDR),
        .s00_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s00_axi_arprot(axi_smc_M08_AXI_ARPROT),
        .s00_axi_arready(axi_smc_M08_AXI_ARREADY),
        .s00_axi_arvalid(axi_smc_M08_AXI_ARVALID),
        .s00_axi_awaddr(axi_smc_M08_AXI_AWADDR),
        .s00_axi_awprot(axi_smc_M08_AXI_AWPROT),
        .s00_axi_awready(axi_smc_M08_AXI_AWREADY),
        .s00_axi_awvalid(axi_smc_M08_AXI_AWVALID),
        .s00_axi_bready(axi_smc_M08_AXI_BREADY),
        .s00_axi_bresp(axi_smc_M08_AXI_BRESP),
        .s00_axi_bvalid(axi_smc_M08_AXI_BVALID),
        .s00_axi_rdata(axi_smc_M08_AXI_RDATA),
        .s00_axi_rready(axi_smc_M08_AXI_RREADY),
        .s00_axi_rresp(axi_smc_M08_AXI_RRESP),
        .s00_axi_rvalid(axi_smc_M08_AXI_RVALID),
        .s00_axi_wdata(axi_smc_M08_AXI_WDATA),
        .s00_axi_wready(axi_smc_M08_AXI_WREADY),
        .s00_axi_wstrb(axi_smc_M08_AXI_WSTRB),
        .s00_axi_wvalid(axi_smc_M08_AXI_WVALID),
        .ser_data(databuf_2_IBUF_OUT),
        .shutter(timepix_shutter_0_shutter),
        .testpoints(TP3X4_datarx_2_testpoints),
        .timetag(timetag_0_1),
        .trigger(Net));
  design_1_TP3X4_datarx_1_1 TP3X4_datarx_3
       (.axis_clk(xxv_ethernet_0_tx_clk_out_1),
        .axis_tdata(TP3X4_datarx_3_axis_TDATA),
        .axis_tlast(TP3X4_datarx_3_axis_TLAST),
        .axis_tready(TP3X4_datarx_3_axis_TREADY),
        .axis_tvalid(TP3X4_datarx_3_axis_TVALID),
        .data_clk(util_ds_buf_0_BUFG_O),
        .global_timer_reset(reset_sync_0_res_out_n),
        .high_res_ET(elapsed_time_0_elapsed_time),
        .hold_ET(TP3X4_datarx_3_hold_ET),
        .inhibit_pseudo_resp(gpio_slice_26_Dout),
        .max_UDP_pkt_time(gpio_slice_25_18_Dout),
        .pairmask(xlslice_23_17_Dout),
        .s00_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s00_axi_araddr(axi_smc_M04_AXI_ARADDR),
        .s00_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s00_axi_arprot(axi_smc_M04_AXI_ARPROT),
        .s00_axi_arready(axi_smc_M04_AXI_ARREADY),
        .s00_axi_arvalid(axi_smc_M04_AXI_ARVALID),
        .s00_axi_awaddr(axi_smc_M04_AXI_AWADDR),
        .s00_axi_awprot(axi_smc_M04_AXI_AWPROT),
        .s00_axi_awready(axi_smc_M04_AXI_AWREADY),
        .s00_axi_awvalid(axi_smc_M04_AXI_AWVALID),
        .s00_axi_bready(axi_smc_M04_AXI_BREADY),
        .s00_axi_bresp(axi_smc_M04_AXI_BRESP),
        .s00_axi_bvalid(axi_smc_M04_AXI_BVALID),
        .s00_axi_rdata(axi_smc_M04_AXI_RDATA),
        .s00_axi_rready(axi_smc_M04_AXI_RREADY),
        .s00_axi_rresp(axi_smc_M04_AXI_RRESP),
        .s00_axi_rvalid(axi_smc_M04_AXI_RVALID),
        .s00_axi_wdata(axi_smc_M04_AXI_WDATA),
        .s00_axi_wready(axi_smc_M04_AXI_WREADY),
        .s00_axi_wstrb(axi_smc_M04_AXI_WSTRB),
        .s00_axi_wvalid(axi_smc_M04_AXI_WVALID),
        .ser_data(databuf_3_IBUF_OUT),
        .shutter(timepix_shutter_0_shutter),
        .testpoints(TP3X4_datarx_3_testpoints),
        .timetag(timetag_0_1),
        .trigger(Net));
  design_1_axi_fifo_mm_s_0_1 axi_fifo_mm_s_1
       (.axi_str_rxd_tdata(axis_dwidth_converter_1_M_AXIS_TDATA),
        .axi_str_rxd_tkeep(axis_dwidth_converter_1_M_AXIS_TKEEP),
        .axi_str_rxd_tlast(axis_dwidth_converter_1_M_AXIS_TLAST),
        .axi_str_rxd_tready(axis_dwidth_converter_1_M_AXIS_TREADY),
        .axi_str_rxd_tvalid(axis_dwidth_converter_1_M_AXIS_TVALID),
        .axi_str_txd_tdata(axi_fifo_mm_s_1_AXI_STR_TXD_TDATA),
        .axi_str_txd_tkeep(axi_fifo_mm_s_1_AXI_STR_TXD_TKEEP),
        .axi_str_txd_tlast(axi_fifo_mm_s_1_AXI_STR_TXD_TLAST),
        .axi_str_txd_tready(axi_fifo_mm_s_1_AXI_STR_TXD_TREADY),
        .axi_str_txd_tvalid(axi_fifo_mm_s_1_AXI_STR_TXD_TVALID),
        .s2mm_prmry_reset_out_n(axi_fifo_mm_s_1_s2mm_prmry_reset_out_n),
        .s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M06_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M06_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M06_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M06_AXI_AWADDR),
        .s_axi_awready(axi_smc_M06_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M06_AXI_AWVALID),
        .s_axi_bready(axi_smc_M06_AXI_BREADY),
        .s_axi_bresp(axi_smc_M06_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M06_AXI_BVALID),
        .s_axi_rdata(axi_smc_M06_AXI_RDATA),
        .s_axi_rready(axi_smc_M06_AXI_RREADY),
        .s_axi_rresp(axi_smc_M06_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M06_AXI_RVALID),
        .s_axi_wdata(axi_smc_M06_AXI_WDATA),
        .s_axi_wready(axi_smc_M06_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M06_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M06_AXI_WVALID));
  design_1_axi_gpio_0_0 axi_gpio_0
       (.gpio2_io_o(axi_gpio_0_gpio2_io_o),
        .gpio_io_i({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .gpio_io_o(axi_gpio_0_gpio_io_o),
        .s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M14_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M14_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M14_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M14_AXI_AWADDR),
        .s_axi_awready(axi_smc_M14_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M14_AXI_AWVALID),
        .s_axi_bready(axi_smc_M14_AXI_BREADY),
        .s_axi_bresp(axi_smc_M14_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M14_AXI_BVALID),
        .s_axi_rdata(axi_smc_M14_AXI_RDATA),
        .s_axi_rready(axi_smc_M14_AXI_RREADY),
        .s_axi_rresp(axi_smc_M14_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M14_AXI_RVALID),
        .s_axi_wdata(axi_smc_M14_AXI_WDATA),
        .s_axi_wready(axi_smc_M14_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M14_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M14_AXI_WVALID));
  design_1_axi_intc_0_0 axi_intc_0
       (.intr(xlconcat_5_dout),
        .irq(axi_intc_0_interrupt_INTERRUPT),
        .s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M10_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M10_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M10_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M10_AXI_AWADDR),
        .s_axi_awready(axi_smc_M10_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M10_AXI_AWVALID),
        .s_axi_bready(axi_smc_M10_AXI_BREADY),
        .s_axi_bresp(axi_smc_M10_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M10_AXI_BVALID),
        .s_axi_rdata(axi_smc_M10_AXI_RDATA),
        .s_axi_rready(axi_smc_M10_AXI_RREADY),
        .s_axi_rresp(axi_smc_M10_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M10_AXI_RVALID),
        .s_axi_wdata(axi_smc_M10_AXI_WDATA),
        .s_axi_wready(axi_smc_M10_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M10_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M10_AXI_WVALID));
  design_1_axi_quad_spi_0_0 axi_quad_spi_0
       (.ext_spi_clk(ddr3_0_c0_ddr3_ui_clk),
        .io0_i(1'b0),
        .io0_o(axi_quad_spi_0_io0_o),
        .io1_i(io1_i_0_1),
        .s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M11_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M11_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M11_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M11_AXI_AWADDR),
        .s_axi_awready(axi_smc_M11_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M11_AXI_AWVALID),
        .s_axi_bready(axi_smc_M11_AXI_BREADY),
        .s_axi_bresp(axi_smc_M11_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M11_AXI_BVALID),
        .s_axi_rdata(axi_smc_M11_AXI_RDATA),
        .s_axi_rready(axi_smc_M11_AXI_RREADY),
        .s_axi_rresp(axi_smc_M11_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M11_AXI_RVALID),
        .s_axi_wdata(axi_smc_M11_AXI_WDATA),
        .s_axi_wready(axi_smc_M11_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M11_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M11_AXI_WVALID),
        .sck_i(1'b0),
        .sck_o(axi_quad_spi_0_sck_o),
        .ss_i({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ss_o(axi_quad_spi_0_ss_o));
  design_1_axi_smc_0 axi_smc
       (.M00_AXI_araddr(axi_smc_M00_AXI_ARADDR),
        .M00_AXI_arburst(axi_smc_M00_AXI_ARBURST),
        .M00_AXI_arcache(axi_smc_M00_AXI_ARCACHE),
        .M00_AXI_arlen(axi_smc_M00_AXI_ARLEN),
        .M00_AXI_arlock(axi_smc_M00_AXI_ARLOCK),
        .M00_AXI_arprot(axi_smc_M00_AXI_ARPROT),
        .M00_AXI_arqos(axi_smc_M00_AXI_ARQOS),
        .M00_AXI_arready(axi_smc_M00_AXI_ARREADY),
        .M00_AXI_arsize(axi_smc_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(axi_smc_M00_AXI_ARVALID),
        .M00_AXI_awaddr(axi_smc_M00_AXI_AWADDR),
        .M00_AXI_awburst(axi_smc_M00_AXI_AWBURST),
        .M00_AXI_awcache(axi_smc_M00_AXI_AWCACHE),
        .M00_AXI_awlen(axi_smc_M00_AXI_AWLEN),
        .M00_AXI_awlock(axi_smc_M00_AXI_AWLOCK),
        .M00_AXI_awprot(axi_smc_M00_AXI_AWPROT),
        .M00_AXI_awqos(axi_smc_M00_AXI_AWQOS),
        .M00_AXI_awready(axi_smc_M00_AXI_AWREADY),
        .M00_AXI_awsize(axi_smc_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(axi_smc_M00_AXI_AWVALID),
        .M00_AXI_bready(axi_smc_M00_AXI_BREADY),
        .M00_AXI_bresp(axi_smc_M00_AXI_BRESP),
        .M00_AXI_bvalid(axi_smc_M00_AXI_BVALID),
        .M00_AXI_rdata(axi_smc_M00_AXI_RDATA),
        .M00_AXI_rlast(axi_smc_M00_AXI_RLAST),
        .M00_AXI_rready(axi_smc_M00_AXI_RREADY),
        .M00_AXI_rresp(axi_smc_M00_AXI_RRESP),
        .M00_AXI_rvalid(axi_smc_M00_AXI_RVALID),
        .M00_AXI_wdata(axi_smc_M00_AXI_WDATA),
        .M00_AXI_wlast(axi_smc_M00_AXI_WLAST),
        .M00_AXI_wready(axi_smc_M00_AXI_WREADY),
        .M00_AXI_wstrb(axi_smc_M00_AXI_WSTRB),
        .M00_AXI_wvalid(axi_smc_M00_AXI_WVALID),
        .M01_AXI_araddr(axi_smc_M01_AXI_ARADDR),
        .M01_AXI_arprot(axi_smc_M01_AXI_ARPROT),
        .M01_AXI_arready(axi_smc_M01_AXI_ARREADY),
        .M01_AXI_arvalid(axi_smc_M01_AXI_ARVALID),
        .M01_AXI_awaddr(axi_smc_M01_AXI_AWADDR),
        .M01_AXI_awprot(axi_smc_M01_AXI_AWPROT),
        .M01_AXI_awready(axi_smc_M01_AXI_AWREADY),
        .M01_AXI_awvalid(axi_smc_M01_AXI_AWVALID),
        .M01_AXI_bready(axi_smc_M01_AXI_BREADY),
        .M01_AXI_bresp(axi_smc_M01_AXI_BRESP),
        .M01_AXI_bvalid(axi_smc_M01_AXI_BVALID),
        .M01_AXI_rdata(axi_smc_M01_AXI_RDATA),
        .M01_AXI_rready(axi_smc_M01_AXI_RREADY),
        .M01_AXI_rresp(axi_smc_M01_AXI_RRESP),
        .M01_AXI_rvalid(axi_smc_M01_AXI_RVALID),
        .M01_AXI_wdata(axi_smc_M01_AXI_WDATA),
        .M01_AXI_wready(axi_smc_M01_AXI_WREADY),
        .M01_AXI_wstrb(axi_smc_M01_AXI_WSTRB),
        .M01_AXI_wvalid(axi_smc_M01_AXI_WVALID),
        .M02_AXI_araddr(axi_smc_M02_AXI_ARADDR),
        .M02_AXI_arprot(axi_smc_M02_AXI_ARPROT),
        .M02_AXI_arready(axi_smc_M02_AXI_ARREADY),
        .M02_AXI_arvalid(axi_smc_M02_AXI_ARVALID),
        .M02_AXI_awaddr(axi_smc_M02_AXI_AWADDR),
        .M02_AXI_awprot(axi_smc_M02_AXI_AWPROT),
        .M02_AXI_awready(axi_smc_M02_AXI_AWREADY),
        .M02_AXI_awvalid(axi_smc_M02_AXI_AWVALID),
        .M02_AXI_bready(axi_smc_M02_AXI_BREADY),
        .M02_AXI_bresp(axi_smc_M02_AXI_BRESP),
        .M02_AXI_bvalid(axi_smc_M02_AXI_BVALID),
        .M02_AXI_rdata(axi_smc_M02_AXI_RDATA),
        .M02_AXI_rready(axi_smc_M02_AXI_RREADY),
        .M02_AXI_rresp(axi_smc_M02_AXI_RRESP),
        .M02_AXI_rvalid(axi_smc_M02_AXI_RVALID),
        .M02_AXI_wdata(axi_smc_M02_AXI_WDATA),
        .M02_AXI_wready(axi_smc_M02_AXI_WREADY),
        .M02_AXI_wstrb(axi_smc_M02_AXI_WSTRB),
        .M02_AXI_wvalid(axi_smc_M02_AXI_WVALID),
        .M03_AXI_araddr(axi_smc_M03_AXI_ARADDR),
        .M03_AXI_arready(axi_smc_M03_AXI_ARREADY),
        .M03_AXI_arvalid(axi_smc_M03_AXI_ARVALID),
        .M03_AXI_awaddr(axi_smc_M03_AXI_AWADDR),
        .M03_AXI_awready(axi_smc_M03_AXI_AWREADY),
        .M03_AXI_awvalid(axi_smc_M03_AXI_AWVALID),
        .M03_AXI_bready(axi_smc_M03_AXI_BREADY),
        .M03_AXI_bresp(axi_smc_M03_AXI_BRESP),
        .M03_AXI_bvalid(axi_smc_M03_AXI_BVALID),
        .M03_AXI_rdata(axi_smc_M03_AXI_RDATA),
        .M03_AXI_rready(axi_smc_M03_AXI_RREADY),
        .M03_AXI_rresp(axi_smc_M03_AXI_RRESP),
        .M03_AXI_rvalid(axi_smc_M03_AXI_RVALID),
        .M03_AXI_wdata(axi_smc_M03_AXI_WDATA),
        .M03_AXI_wready(axi_smc_M03_AXI_WREADY),
        .M03_AXI_wstrb(axi_smc_M03_AXI_WSTRB),
        .M03_AXI_wvalid(axi_smc_M03_AXI_WVALID),
        .M04_AXI_araddr(axi_smc_M04_AXI_ARADDR),
        .M04_AXI_arprot(axi_smc_M04_AXI_ARPROT),
        .M04_AXI_arready(axi_smc_M04_AXI_ARREADY),
        .M04_AXI_arvalid(axi_smc_M04_AXI_ARVALID),
        .M04_AXI_awaddr(axi_smc_M04_AXI_AWADDR),
        .M04_AXI_awprot(axi_smc_M04_AXI_AWPROT),
        .M04_AXI_awready(axi_smc_M04_AXI_AWREADY),
        .M04_AXI_awvalid(axi_smc_M04_AXI_AWVALID),
        .M04_AXI_bready(axi_smc_M04_AXI_BREADY),
        .M04_AXI_bresp(axi_smc_M04_AXI_BRESP),
        .M04_AXI_bvalid(axi_smc_M04_AXI_BVALID),
        .M04_AXI_rdata(axi_smc_M04_AXI_RDATA),
        .M04_AXI_rready(axi_smc_M04_AXI_RREADY),
        .M04_AXI_rresp(axi_smc_M04_AXI_RRESP),
        .M04_AXI_rvalid(axi_smc_M04_AXI_RVALID),
        .M04_AXI_wdata(axi_smc_M04_AXI_WDATA),
        .M04_AXI_wready(axi_smc_M04_AXI_WREADY),
        .M04_AXI_wstrb(axi_smc_M04_AXI_WSTRB),
        .M04_AXI_wvalid(axi_smc_M04_AXI_WVALID),
        .M05_AXI_araddr(axi_smc_M05_AXI_ARADDR),
        .M05_AXI_arprot(axi_smc_M05_AXI_ARPROT),
        .M05_AXI_arready(axi_smc_M05_AXI_ARREADY),
        .M05_AXI_arvalid(axi_smc_M05_AXI_ARVALID),
        .M05_AXI_awaddr(axi_smc_M05_AXI_AWADDR),
        .M05_AXI_awprot(axi_smc_M05_AXI_AWPROT),
        .M05_AXI_awready(axi_smc_M05_AXI_AWREADY),
        .M05_AXI_awvalid(axi_smc_M05_AXI_AWVALID),
        .M05_AXI_bready(axi_smc_M05_AXI_BREADY),
        .M05_AXI_bresp(axi_smc_M05_AXI_BRESP),
        .M05_AXI_bvalid(axi_smc_M05_AXI_BVALID),
        .M05_AXI_rdata(axi_smc_M05_AXI_RDATA),
        .M05_AXI_rready(axi_smc_M05_AXI_RREADY),
        .M05_AXI_rresp(axi_smc_M05_AXI_RRESP),
        .M05_AXI_rvalid(axi_smc_M05_AXI_RVALID),
        .M05_AXI_wdata(axi_smc_M05_AXI_WDATA),
        .M05_AXI_wready(axi_smc_M05_AXI_WREADY),
        .M05_AXI_wstrb(axi_smc_M05_AXI_WSTRB),
        .M05_AXI_wvalid(axi_smc_M05_AXI_WVALID),
        .M06_AXI_araddr(axi_smc_M06_AXI_ARADDR),
        .M06_AXI_arready(axi_smc_M06_AXI_ARREADY),
        .M06_AXI_arvalid(axi_smc_M06_AXI_ARVALID),
        .M06_AXI_awaddr(axi_smc_M06_AXI_AWADDR),
        .M06_AXI_awready(axi_smc_M06_AXI_AWREADY),
        .M06_AXI_awvalid(axi_smc_M06_AXI_AWVALID),
        .M06_AXI_bready(axi_smc_M06_AXI_BREADY),
        .M06_AXI_bresp(axi_smc_M06_AXI_BRESP),
        .M06_AXI_bvalid(axi_smc_M06_AXI_BVALID),
        .M06_AXI_rdata(axi_smc_M06_AXI_RDATA),
        .M06_AXI_rready(axi_smc_M06_AXI_RREADY),
        .M06_AXI_rresp(axi_smc_M06_AXI_RRESP),
        .M06_AXI_rvalid(axi_smc_M06_AXI_RVALID),
        .M06_AXI_wdata(axi_smc_M06_AXI_WDATA),
        .M06_AXI_wready(axi_smc_M06_AXI_WREADY),
        .M06_AXI_wstrb(axi_smc_M06_AXI_WSTRB),
        .M06_AXI_wvalid(axi_smc_M06_AXI_WVALID),
        .M07_AXI_araddr(axi_smc_M07_AXI_ARADDR),
        .M07_AXI_arprot(axi_smc_M07_AXI_ARPROT),
        .M07_AXI_arready(axi_smc_M07_AXI_ARREADY),
        .M07_AXI_arvalid(axi_smc_M07_AXI_ARVALID),
        .M07_AXI_awaddr(axi_smc_M07_AXI_AWADDR),
        .M07_AXI_awprot(axi_smc_M07_AXI_AWPROT),
        .M07_AXI_awready(axi_smc_M07_AXI_AWREADY),
        .M07_AXI_awvalid(axi_smc_M07_AXI_AWVALID),
        .M07_AXI_bready(axi_smc_M07_AXI_BREADY),
        .M07_AXI_bresp(axi_smc_M07_AXI_BRESP),
        .M07_AXI_bvalid(axi_smc_M07_AXI_BVALID),
        .M07_AXI_rdata(axi_smc_M07_AXI_RDATA),
        .M07_AXI_rready(axi_smc_M07_AXI_RREADY),
        .M07_AXI_rresp(axi_smc_M07_AXI_RRESP),
        .M07_AXI_rvalid(axi_smc_M07_AXI_RVALID),
        .M07_AXI_wdata(axi_smc_M07_AXI_WDATA),
        .M07_AXI_wready(axi_smc_M07_AXI_WREADY),
        .M07_AXI_wstrb(axi_smc_M07_AXI_WSTRB),
        .M07_AXI_wvalid(axi_smc_M07_AXI_WVALID),
        .M08_AXI_araddr(axi_smc_M08_AXI_ARADDR),
        .M08_AXI_arprot(axi_smc_M08_AXI_ARPROT),
        .M08_AXI_arready(axi_smc_M08_AXI_ARREADY),
        .M08_AXI_arvalid(axi_smc_M08_AXI_ARVALID),
        .M08_AXI_awaddr(axi_smc_M08_AXI_AWADDR),
        .M08_AXI_awprot(axi_smc_M08_AXI_AWPROT),
        .M08_AXI_awready(axi_smc_M08_AXI_AWREADY),
        .M08_AXI_awvalid(axi_smc_M08_AXI_AWVALID),
        .M08_AXI_bready(axi_smc_M08_AXI_BREADY),
        .M08_AXI_bresp(axi_smc_M08_AXI_BRESP),
        .M08_AXI_bvalid(axi_smc_M08_AXI_BVALID),
        .M08_AXI_rdata(axi_smc_M08_AXI_RDATA),
        .M08_AXI_rready(axi_smc_M08_AXI_RREADY),
        .M08_AXI_rresp(axi_smc_M08_AXI_RRESP),
        .M08_AXI_rvalid(axi_smc_M08_AXI_RVALID),
        .M08_AXI_wdata(axi_smc_M08_AXI_WDATA),
        .M08_AXI_wready(axi_smc_M08_AXI_WREADY),
        .M08_AXI_wstrb(axi_smc_M08_AXI_WSTRB),
        .M08_AXI_wvalid(axi_smc_M08_AXI_WVALID),
        .M09_AXI_araddr(axi_smc_M09_AXI_ARADDR),
        .M09_AXI_arready(axi_smc_M09_AXI_ARREADY),
        .M09_AXI_arvalid(axi_smc_M09_AXI_ARVALID),
        .M09_AXI_awaddr(axi_smc_M09_AXI_AWADDR),
        .M09_AXI_awready(axi_smc_M09_AXI_AWREADY),
        .M09_AXI_awvalid(axi_smc_M09_AXI_AWVALID),
        .M09_AXI_bready(axi_smc_M09_AXI_BREADY),
        .M09_AXI_bresp(axi_smc_M09_AXI_BRESP),
        .M09_AXI_bvalid(axi_smc_M09_AXI_BVALID),
        .M09_AXI_rdata(axi_smc_M09_AXI_RDATA),
        .M09_AXI_rready(axi_smc_M09_AXI_RREADY),
        .M09_AXI_rresp(axi_smc_M09_AXI_RRESP),
        .M09_AXI_rvalid(axi_smc_M09_AXI_RVALID),
        .M09_AXI_wdata(axi_smc_M09_AXI_WDATA),
        .M09_AXI_wready(axi_smc_M09_AXI_WREADY),
        .M09_AXI_wstrb(axi_smc_M09_AXI_WSTRB),
        .M09_AXI_wvalid(axi_smc_M09_AXI_WVALID),
        .M10_AXI_araddr(axi_smc_M10_AXI_ARADDR),
        .M10_AXI_arready(axi_smc_M10_AXI_ARREADY),
        .M10_AXI_arvalid(axi_smc_M10_AXI_ARVALID),
        .M10_AXI_awaddr(axi_smc_M10_AXI_AWADDR),
        .M10_AXI_awready(axi_smc_M10_AXI_AWREADY),
        .M10_AXI_awvalid(axi_smc_M10_AXI_AWVALID),
        .M10_AXI_bready(axi_smc_M10_AXI_BREADY),
        .M10_AXI_bresp(axi_smc_M10_AXI_BRESP),
        .M10_AXI_bvalid(axi_smc_M10_AXI_BVALID),
        .M10_AXI_rdata(axi_smc_M10_AXI_RDATA),
        .M10_AXI_rready(axi_smc_M10_AXI_RREADY),
        .M10_AXI_rresp(axi_smc_M10_AXI_RRESP),
        .M10_AXI_rvalid(axi_smc_M10_AXI_RVALID),
        .M10_AXI_wdata(axi_smc_M10_AXI_WDATA),
        .M10_AXI_wready(axi_smc_M10_AXI_WREADY),
        .M10_AXI_wstrb(axi_smc_M10_AXI_WSTRB),
        .M10_AXI_wvalid(axi_smc_M10_AXI_WVALID),
        .M11_AXI_araddr(axi_smc_M11_AXI_ARADDR),
        .M11_AXI_arready(axi_smc_M11_AXI_ARREADY),
        .M11_AXI_arvalid(axi_smc_M11_AXI_ARVALID),
        .M11_AXI_awaddr(axi_smc_M11_AXI_AWADDR),
        .M11_AXI_awready(axi_smc_M11_AXI_AWREADY),
        .M11_AXI_awvalid(axi_smc_M11_AXI_AWVALID),
        .M11_AXI_bready(axi_smc_M11_AXI_BREADY),
        .M11_AXI_bresp(axi_smc_M11_AXI_BRESP),
        .M11_AXI_bvalid(axi_smc_M11_AXI_BVALID),
        .M11_AXI_rdata(axi_smc_M11_AXI_RDATA),
        .M11_AXI_rready(axi_smc_M11_AXI_RREADY),
        .M11_AXI_rresp(axi_smc_M11_AXI_RRESP),
        .M11_AXI_rvalid(axi_smc_M11_AXI_RVALID),
        .M11_AXI_wdata(axi_smc_M11_AXI_WDATA),
        .M11_AXI_wready(axi_smc_M11_AXI_WREADY),
        .M11_AXI_wstrb(axi_smc_M11_AXI_WSTRB),
        .M11_AXI_wvalid(axi_smc_M11_AXI_WVALID),
        .M12_AXI_araddr(axi_smc_M12_AXI_ARADDR),
        .M12_AXI_arready(axi_smc_M12_AXI_ARREADY),
        .M12_AXI_arvalid(axi_smc_M12_AXI_ARVALID),
        .M12_AXI_awaddr(axi_smc_M12_AXI_AWADDR),
        .M12_AXI_awready(axi_smc_M12_AXI_AWREADY),
        .M12_AXI_awvalid(axi_smc_M12_AXI_AWVALID),
        .M12_AXI_bready(axi_smc_M12_AXI_BREADY),
        .M12_AXI_bresp(axi_smc_M12_AXI_BRESP),
        .M12_AXI_bvalid(axi_smc_M12_AXI_BVALID),
        .M12_AXI_rdata(axi_smc_M12_AXI_RDATA),
        .M12_AXI_rready(axi_smc_M12_AXI_RREADY),
        .M12_AXI_rresp(axi_smc_M12_AXI_RRESP),
        .M12_AXI_rvalid(axi_smc_M12_AXI_RVALID),
        .M12_AXI_wdata(axi_smc_M12_AXI_WDATA),
        .M12_AXI_wready(axi_smc_M12_AXI_WREADY),
        .M12_AXI_wstrb(axi_smc_M12_AXI_WSTRB),
        .M12_AXI_wvalid(axi_smc_M12_AXI_WVALID),
        .M13_AXI_araddr(axi_smc_M13_AXI_ARADDR),
        .M13_AXI_arready(axi_smc_M13_AXI_ARREADY),
        .M13_AXI_arvalid(axi_smc_M13_AXI_ARVALID),
        .M13_AXI_awaddr(axi_smc_M13_AXI_AWADDR),
        .M13_AXI_awready(axi_smc_M13_AXI_AWREADY),
        .M13_AXI_awvalid(axi_smc_M13_AXI_AWVALID),
        .M13_AXI_bready(axi_smc_M13_AXI_BREADY),
        .M13_AXI_bresp(axi_smc_M13_AXI_BRESP),
        .M13_AXI_bvalid(axi_smc_M13_AXI_BVALID),
        .M13_AXI_rdata(axi_smc_M13_AXI_RDATA),
        .M13_AXI_rready(axi_smc_M13_AXI_RREADY),
        .M13_AXI_rresp(axi_smc_M13_AXI_RRESP),
        .M13_AXI_rvalid(axi_smc_M13_AXI_RVALID),
        .M13_AXI_wdata(axi_smc_M13_AXI_WDATA),
        .M13_AXI_wready(axi_smc_M13_AXI_WREADY),
        .M13_AXI_wstrb(axi_smc_M13_AXI_WSTRB),
        .M13_AXI_wvalid(axi_smc_M13_AXI_WVALID),
        .M14_AXI_araddr(axi_smc_M14_AXI_ARADDR),
        .M14_AXI_arready(axi_smc_M14_AXI_ARREADY),
        .M14_AXI_arvalid(axi_smc_M14_AXI_ARVALID),
        .M14_AXI_awaddr(axi_smc_M14_AXI_AWADDR),
        .M14_AXI_awready(axi_smc_M14_AXI_AWREADY),
        .M14_AXI_awvalid(axi_smc_M14_AXI_AWVALID),
        .M14_AXI_bready(axi_smc_M14_AXI_BREADY),
        .M14_AXI_bresp(axi_smc_M14_AXI_BRESP),
        .M14_AXI_bvalid(axi_smc_M14_AXI_BVALID),
        .M14_AXI_rdata(axi_smc_M14_AXI_RDATA),
        .M14_AXI_rready(axi_smc_M14_AXI_RREADY),
        .M14_AXI_rresp(axi_smc_M14_AXI_RRESP),
        .M14_AXI_rvalid(axi_smc_M14_AXI_RVALID),
        .M14_AXI_wdata(axi_smc_M14_AXI_WDATA),
        .M14_AXI_wready(axi_smc_M14_AXI_WREADY),
        .M14_AXI_wstrb(axi_smc_M14_AXI_WSTRB),
        .M14_AXI_wvalid(axi_smc_M14_AXI_WVALID),
        .S00_AXI_araddr(microblaze_0_M_AXI_DC_ARADDR),
        .S00_AXI_arburst(microblaze_0_M_AXI_DC_ARBURST),
        .S00_AXI_arcache(microblaze_0_M_AXI_DC_ARCACHE),
        .S00_AXI_arlen(microblaze_0_M_AXI_DC_ARLEN),
        .S00_AXI_arlock(microblaze_0_M_AXI_DC_ARLOCK),
        .S00_AXI_arprot(microblaze_0_M_AXI_DC_ARPROT),
        .S00_AXI_arqos(microblaze_0_M_AXI_DC_ARQOS),
        .S00_AXI_arready(microblaze_0_M_AXI_DC_ARREADY),
        .S00_AXI_arsize(microblaze_0_M_AXI_DC_ARSIZE),
        .S00_AXI_arvalid(microblaze_0_M_AXI_DC_ARVALID),
        .S00_AXI_awaddr(microblaze_0_M_AXI_DC_AWADDR),
        .S00_AXI_awburst(microblaze_0_M_AXI_DC_AWBURST),
        .S00_AXI_awcache(microblaze_0_M_AXI_DC_AWCACHE),
        .S00_AXI_awlen(microblaze_0_M_AXI_DC_AWLEN),
        .S00_AXI_awlock(microblaze_0_M_AXI_DC_AWLOCK),
        .S00_AXI_awprot(microblaze_0_M_AXI_DC_AWPROT),
        .S00_AXI_awqos(microblaze_0_M_AXI_DC_AWQOS),
        .S00_AXI_awready(microblaze_0_M_AXI_DC_AWREADY),
        .S00_AXI_awsize(microblaze_0_M_AXI_DC_AWSIZE),
        .S00_AXI_awvalid(microblaze_0_M_AXI_DC_AWVALID),
        .S00_AXI_bready(microblaze_0_M_AXI_DC_BREADY),
        .S00_AXI_bresp(microblaze_0_M_AXI_DC_BRESP),
        .S00_AXI_bvalid(microblaze_0_M_AXI_DC_BVALID),
        .S00_AXI_rdata(microblaze_0_M_AXI_DC_RDATA),
        .S00_AXI_rlast(microblaze_0_M_AXI_DC_RLAST),
        .S00_AXI_rready(microblaze_0_M_AXI_DC_RREADY),
        .S00_AXI_rresp(microblaze_0_M_AXI_DC_RRESP),
        .S00_AXI_rvalid(microblaze_0_M_AXI_DC_RVALID),
        .S00_AXI_wdata(microblaze_0_M_AXI_DC_WDATA),
        .S00_AXI_wlast(microblaze_0_M_AXI_DC_WLAST),
        .S00_AXI_wready(microblaze_0_M_AXI_DC_WREADY),
        .S00_AXI_wstrb(microblaze_0_M_AXI_DC_WSTRB),
        .S00_AXI_wvalid(microblaze_0_M_AXI_DC_WVALID),
        .S01_AXI_araddr(microblaze_0_M_AXI_DP_ARADDR),
        .S01_AXI_arprot(microblaze_0_M_AXI_DP_ARPROT),
        .S01_AXI_arready(microblaze_0_M_AXI_DP_ARREADY),
        .S01_AXI_arvalid(microblaze_0_M_AXI_DP_ARVALID),
        .S01_AXI_awaddr(microblaze_0_M_AXI_DP_AWADDR),
        .S01_AXI_awprot(microblaze_0_M_AXI_DP_AWPROT),
        .S01_AXI_awready(microblaze_0_M_AXI_DP_AWREADY),
        .S01_AXI_awvalid(microblaze_0_M_AXI_DP_AWVALID),
        .S01_AXI_bready(microblaze_0_M_AXI_DP_BREADY),
        .S01_AXI_bresp(microblaze_0_M_AXI_DP_BRESP),
        .S01_AXI_bvalid(microblaze_0_M_AXI_DP_BVALID),
        .S01_AXI_rdata(microblaze_0_M_AXI_DP_RDATA),
        .S01_AXI_rready(microblaze_0_M_AXI_DP_RREADY),
        .S01_AXI_rresp(microblaze_0_M_AXI_DP_RRESP),
        .S01_AXI_rvalid(microblaze_0_M_AXI_DP_RVALID),
        .S01_AXI_wdata(microblaze_0_M_AXI_DP_WDATA),
        .S01_AXI_wready(microblaze_0_M_AXI_DP_WREADY),
        .S01_AXI_wstrb(microblaze_0_M_AXI_DP_WSTRB),
        .S01_AXI_wvalid(microblaze_0_M_AXI_DP_WVALID),
        .S02_AXI_araddr(microblaze_0_M_AXI_IC_ARADDR),
        .S02_AXI_arburst(microblaze_0_M_AXI_IC_ARBURST),
        .S02_AXI_arcache(microblaze_0_M_AXI_IC_ARCACHE),
        .S02_AXI_arlen(microblaze_0_M_AXI_IC_ARLEN),
        .S02_AXI_arlock(microblaze_0_M_AXI_IC_ARLOCK),
        .S02_AXI_arprot(microblaze_0_M_AXI_IC_ARPROT),
        .S02_AXI_arqos(microblaze_0_M_AXI_IC_ARQOS),
        .S02_AXI_arready(microblaze_0_M_AXI_IC_ARREADY),
        .S02_AXI_arsize(microblaze_0_M_AXI_IC_ARSIZE),
        .S02_AXI_arvalid(microblaze_0_M_AXI_IC_ARVALID),
        .S02_AXI_rdata(microblaze_0_M_AXI_IC_RDATA),
        .S02_AXI_rlast(microblaze_0_M_AXI_IC_RLAST),
        .S02_AXI_rready(microblaze_0_M_AXI_IC_RREADY),
        .S02_AXI_rresp(microblaze_0_M_AXI_IC_RRESP),
        .S02_AXI_rvalid(microblaze_0_M_AXI_IC_RVALID),
        .aclk(ddr3_0_c0_ddr3_ui_clk),
        .aclk1(ddr4_0_c0_ddr4_ui_clk),
        .aresetn(rst_clk_wiz_1_100M_peripheral_aresetn));
  design_1_axi_timer_0_0 axi_timer_0
       (.capturetrig0(1'b0),
        .capturetrig1(1'b0),
        .freeze(1'b0),
        .interrupt(axi_timer_0_interrupt),
        .s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M12_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M12_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M12_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M12_AXI_AWADDR),
        .s_axi_awready(axi_smc_M12_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M12_AXI_AWVALID),
        .s_axi_bready(axi_smc_M12_AXI_BREADY),
        .s_axi_bresp(axi_smc_M12_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M12_AXI_BVALID),
        .s_axi_rdata(axi_smc_M12_AXI_RDATA),
        .s_axi_rready(axi_smc_M12_AXI_RREADY),
        .s_axi_rresp(axi_smc_M12_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M12_AXI_RVALID),
        .s_axi_wdata(axi_smc_M12_AXI_WDATA),
        .s_axi_wready(axi_smc_M12_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M12_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M12_AXI_WVALID));
  design_1_axi_uartlite_0_0 axi_uartlite_0
       (.rx(axi_uartlite_0_UART_RxD),
        .s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M09_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M09_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M09_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M09_AXI_AWADDR),
        .s_axi_awready(axi_smc_M09_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M09_AXI_AWVALID),
        .s_axi_bready(axi_smc_M09_AXI_BREADY),
        .s_axi_bresp(axi_smc_M09_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M09_AXI_BVALID),
        .s_axi_rdata(axi_smc_M09_AXI_RDATA),
        .s_axi_rready(axi_smc_M09_AXI_RREADY),
        .s_axi_rresp(axi_smc_M09_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M09_AXI_RVALID),
        .s_axi_wdata(axi_smc_M09_AXI_WDATA),
        .s_axi_wready(axi_smc_M09_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M09_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M09_AXI_WVALID),
        .tx(axi_uartlite_0_UART_TxD));
  design_1_axis_dwidth_converter_0_0 axis_dwidth_converter_0
       (.aclk(ddr3_0_c0_ddr3_ui_clk),
        .aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .m_axis_tdata(axis_dwidth_converter_0_M_AXIS_TDATA),
        .m_axis_tkeep(axis_dwidth_converter_0_M_AXIS_TKEEP),
        .m_axis_tlast(axis_dwidth_converter_0_M_AXIS_TLAST),
        .m_axis_tready(axis_dwidth_converter_0_M_AXIS_TREADY),
        .m_axis_tvalid(axis_dwidth_converter_0_M_AXIS_TVALID),
        .s_axis_tdata(axi_fifo_mm_s_1_AXI_STR_TXD_TDATA),
        .s_axis_tkeep(axi_fifo_mm_s_1_AXI_STR_TXD_TKEEP),
        .s_axis_tlast(axi_fifo_mm_s_1_AXI_STR_TXD_TLAST),
        .s_axis_tready(axi_fifo_mm_s_1_AXI_STR_TXD_TREADY),
        .s_axis_tvalid(axi_fifo_mm_s_1_AXI_STR_TXD_TVALID));
  design_1_axis_dwidth_converter_0_1 axis_dwidth_converter_1
       (.aclk(ddr3_0_c0_ddr3_ui_clk),
        .aresetn(axi_fifo_mm_s_1_s2mm_prmry_reset_out_n),
        .m_axis_tdata(axis_dwidth_converter_1_M_AXIS_TDATA),
        .m_axis_tkeep(axis_dwidth_converter_1_M_AXIS_TKEEP),
        .m_axis_tlast(axis_dwidth_converter_1_M_AXIS_TLAST),
        .m_axis_tready(axis_dwidth_converter_1_M_AXIS_TREADY),
        .m_axis_tvalid(axis_dwidth_converter_1_M_AXIS_TVALID),
        .s_axis_tdata(cc_fifo_3_M_AXIS_TDATA),
        .s_axis_tkeep(cc_fifo_3_M_AXIS_TKEEP),
        .s_axis_tlast(cc_fifo_3_M_AXIS_TLAST),
        .s_axis_tready(cc_fifo_3_M_AXIS_TREADY),
        .s_axis_tvalid(cc_fifo_3_M_AXIS_TVALID));
  design_1_axis_switch_0_0 axis_switch_0
       (.aclk(xxv_ethernet_0_tx_clk_out_1),
        .aresetn(util_reduced_logic_0_Res),
        .m_axis_tdata(axis_switch_0_M00_AXIS_TDATA),
        .m_axis_tkeep(axis_switch_0_M00_AXIS_TKEEP),
        .m_axis_tlast(axis_switch_0_M00_AXIS_TLAST),
        .m_axis_tready(axis_switch_0_M00_AXIS_TREADY),
        .m_axis_tvalid(axis_switch_0_M00_AXIS_TVALID),
        .s_axis_tdata({cc_fifo_2_M_AXIS_TDATA,core_buffer_3_M_AXIS_TDATA,core_buffer_2_M_AXIS_TDATA,core_buffer_1_M_AXIS_TDATA,core_buffer_0_M_AXIS_TDATA}),
        .s_axis_tkeep({cc_fifo_2_M_AXIS_TKEEP,core_buffer_3_M_AXIS_TKEEP,core_buffer_2_M_AXIS_TKEEP,core_buffer_1_M_AXIS_TKEEP,core_buffer_0_M_AXIS_TKEEP}),
        .s_axis_tlast({cc_fifo_2_M_AXIS_TLAST,core_buffer_3_M_AXIS_TLAST,core_buffer_2_M_AXIS_TLAST,core_buffer_1_M_AXIS_TLAST,core_buffer_0_M_AXIS_TLAST}),
        .s_axis_tready({cc_fifo_2_M_AXIS_TREADY,core_buffer_3_M_AXIS_TREADY,core_buffer_2_M_AXIS_TREADY,core_buffer_1_M_AXIS_TREADY,core_buffer_0_M_AXIS_TREADY}),
        .s_axis_tuser({cc_fifo_2_M_AXIS_TUSER,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tvalid({cc_fifo_2_M_AXIS_TVALID,core_buffer_3_M_AXIS_TVALID,core_buffer_2_M_AXIS_TVALID,core_buffer_1_M_AXIS_TVALID,core_buffer_0_M_AXIS_TVALID}),
        .s_decode_err(axis_switch_0_s_decode_err),
        .s_req_suppress(gpio_slice_4_Dout));
  design_1_util_ds_buf_0_2 bufg_0
       (.BUFG_I(dataclkbuf_3_IBUF_OUT),
        .BUFG_O(util_ds_buf_0_BUFG_O));
  design_1_cc_fifo_0_1 cc_fifo_2
       (.m_aclk(xxv_ethernet_0_tx_clk_out_1),
        .m_axis_tdata(cc_fifo_2_M_AXIS_TDATA),
        .m_axis_tkeep(cc_fifo_2_M_AXIS_TKEEP),
        .m_axis_tlast(cc_fifo_2_M_AXIS_TLAST),
        .m_axis_tready(cc_fifo_2_M_AXIS_TREADY),
        .m_axis_tuser(cc_fifo_2_M_AXIS_TUSER),
        .m_axis_tvalid(cc_fifo_2_M_AXIS_TVALID),
        .s_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axis_tdata(axis_dwidth_converter_0_M_AXIS_TDATA),
        .s_axis_tkeep(axis_dwidth_converter_0_M_AXIS_TKEEP),
        .s_axis_tlast(axis_dwidth_converter_0_M_AXIS_TLAST),
        .s_axis_tready(axis_dwidth_converter_0_M_AXIS_TREADY),
        .s_axis_tuser({1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tvalid(axis_dwidth_converter_0_M_AXIS_TVALID));
  design_1_cc_fifo_1_0 cc_fifo_3
       (.m_aclk(ddr3_0_c0_ddr3_ui_clk),
        .m_axis_tdata(cc_fifo_3_M_AXIS_TDATA),
        .m_axis_tkeep(cc_fifo_3_M_AXIS_TKEEP),
        .m_axis_tlast(cc_fifo_3_M_AXIS_TLAST),
        .m_axis_tready(cc_fifo_3_M_AXIS_TREADY),
        .m_axis_tvalid(cc_fifo_3_M_AXIS_TVALID),
        .s_aclk(xxv_ethernet_0_rx_clk_out_0),
        .s_aresetn(axi_fifo_mm_s_1_s2mm_prmry_reset_out_n),
        .s_axis_tdata(xxv_ethernet_0_axis_rx_1_TDATA),
        .s_axis_tkeep(xxv_ethernet_0_axis_rx_1_TKEEP),
        .s_axis_tlast(xxv_ethernet_0_axis_rx_1_TLAST),
        .s_axis_tuser({xxv_ethernet_0_axis_rx_1_TUSER,xxv_ethernet_0_axis_rx_1_TUSER,xxv_ethernet_0_axis_rx_1_TUSER,xxv_ethernet_0_axis_rx_1_TUSER}),
        .s_axis_tvalid(xxv_ethernet_0_axis_rx_1_TVALID));
  design_1_clk_wiz_0_0 clk_wiz_0
       (.clk_in1(ddr3_0_c0_ddr3_ui_clk),
        .clk_out1(clk_wiz_0_clk_out1),
        .clk_out2(clk_wiz_0_clk_out2),
        .clk_out3(clk_wiz_0_clk_out3),
        .clk_out4(clk_wiz_0_clk_out4),
        .resetn(rst_ddr4_0_100M_peripheral_aresetn));
  design_1_command_mux_0_1 command_mux_0
       (.enable(timepix3_command_out_0_data_enable_out),
        .enable_n(command_mux_0_enable_n),
        .enable_p(command_mux_0_enable_p),
        .sel(gpio_slice_10_9_Dout),
        .ser_data(timepix3_command_out_0_serial_data_out),
        .serdata_n(command_mux_0_serdata_n),
        .serdata_p(command_mux_0_serdata_p));
  design_1_fifo_generator_0_1 core_buffer_0
       (.m_axis_tdata(core_buffer_0_M_AXIS_TDATA),
        .m_axis_tkeep(core_buffer_0_M_AXIS_TKEEP),
        .m_axis_tlast(core_buffer_0_M_AXIS_TLAST),
        .m_axis_tready(core_buffer_0_M_AXIS_TREADY),
        .m_axis_tvalid(core_buffer_0_M_AXIS_TVALID),
        .s_aclk(xxv_ethernet_0_tx_clk_out_1),
        .s_aresetn(util_reduced_logic_0_Res),
        .s_axis_tdata(TP3X4_datarx_0_axis_TDATA),
        .s_axis_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .s_axis_tlast(TP3X4_datarx_0_axis_TLAST),
        .s_axis_tready(TP3X4_datarx_0_axis_TREADY),
        .s_axis_tvalid(TP3X4_datarx_0_axis_TVALID));
  design_1_core_buffer_0_0 core_buffer_1
       (.m_axis_tdata(core_buffer_1_M_AXIS_TDATA),
        .m_axis_tkeep(core_buffer_1_M_AXIS_TKEEP),
        .m_axis_tlast(core_buffer_1_M_AXIS_TLAST),
        .m_axis_tready(core_buffer_1_M_AXIS_TREADY),
        .m_axis_tvalid(core_buffer_1_M_AXIS_TVALID),
        .s_aclk(xxv_ethernet_0_tx_clk_out_1),
        .s_aresetn(util_reduced_logic_0_Res),
        .s_axis_tdata(TP3X4_datarx_1_axis_TDATA),
        .s_axis_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .s_axis_tlast(TP3X4_datarx_1_axis_TLAST),
        .s_axis_tready(TP3X4_datarx_1_axis_TREADY),
        .s_axis_tvalid(TP3X4_datarx_1_axis_TVALID));
  design_1_core_buffer_0_1 core_buffer_2
       (.m_axis_tdata(core_buffer_2_M_AXIS_TDATA),
        .m_axis_tkeep(core_buffer_2_M_AXIS_TKEEP),
        .m_axis_tlast(core_buffer_2_M_AXIS_TLAST),
        .m_axis_tready(core_buffer_2_M_AXIS_TREADY),
        .m_axis_tvalid(core_buffer_2_M_AXIS_TVALID),
        .s_aclk(xxv_ethernet_0_tx_clk_out_1),
        .s_aresetn(util_reduced_logic_0_Res),
        .s_axis_tdata(TP3X4_datarx_2_axis_TDATA),
        .s_axis_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .s_axis_tlast(TP3X4_datarx_2_axis_TLAST),
        .s_axis_tready(TP3X4_datarx_2_axis_TREADY),
        .s_axis_tvalid(TP3X4_datarx_2_axis_TVALID));
  design_1_core_buffer_0_2 core_buffer_3
       (.m_axis_tdata(core_buffer_3_M_AXIS_TDATA),
        .m_axis_tkeep(core_buffer_3_M_AXIS_TKEEP),
        .m_axis_tlast(core_buffer_3_M_AXIS_TLAST),
        .m_axis_tready(core_buffer_3_M_AXIS_TREADY),
        .m_axis_tvalid(core_buffer_3_M_AXIS_TVALID),
        .s_aclk(xxv_ethernet_0_tx_clk_out_1),
        .s_aresetn(util_reduced_logic_0_Res),
        .s_axis_tdata(TP3X4_datarx_3_axis_TDATA),
        .s_axis_tkeep({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .s_axis_tlast(TP3X4_datarx_3_axis_TLAST),
        .s_axis_tready(TP3X4_datarx_3_axis_TREADY),
        .s_axis_tvalid(TP3X4_datarx_3_axis_TVALID));
  design_1_dataclkbuf_0_0 databuf_0
       (.IBUF_DS_N(IBUF_DS_N_0_1),
        .IBUF_DS_P(IBUF_DS_P_0_1),
        .IBUF_OUT(dataclkbuf_1_IBUF_OUT));
  design_1_databuf_0_0 databuf_1
       (.IBUF_DS_N(ASIC1_Data_n_1),
        .IBUF_DS_P(ASIC1_Data_p_1),
        .IBUF_OUT(databuf_1_IBUF_OUT));
  design_1_databuf_1_0 databuf_2
       (.IBUF_DS_N(ASIC2_Data_n_1),
        .IBUF_DS_P(ASIC2_Data_p_1),
        .IBUF_OUT(databuf_2_IBUF_OUT));
  design_1_databuf_1_1 databuf_3
       (.IBUF_DS_N(ASIC3_Data_n_1),
        .IBUF_DS_P(ASIC3_Data_p_1),
        .IBUF_OUT(databuf_3_IBUF_OUT));
  design_1_util_ds_buf_0_1 dataclkbuf_0
       (.IBUF_DS_N(ASIC0_Clk_n_1),
        .IBUF_DS_P(ASIC0_Clk_p_1),
        .IBUF_OUT(dataclkbuf_0_IBUF_OUT));
  design_1_dataclkbuf_0_1 dataclkbuf_1
       (.IBUF_DS_N(ASIC1_Clk_n_1),
        .IBUF_DS_P(ASIC1_Clk_p_1),
        .IBUF_OUT(dataclkbuf_1_IBUF_OUT1));
  design_1_dataclkbuf_1_0 dataclkbuf_2
       (.IBUF_DS_N(ASIC2_Clk_n_1),
        .IBUF_DS_P(ASIC2_Clk_p_1),
        .IBUF_OUT(dataclkbuf_2_IBUF_OUT));
  design_1_dataclkbuf_1_1 dataclkbuf_3
       (.IBUF_DS_N(ASIC3_Clk_n_1),
        .IBUF_DS_P(ASIC3_Clk_p_1),
        .IBUF_OUT(dataclkbuf_3_IBUF_OUT));
  design_1_ddr4_0_0 ddr4_0
       (.addn_ui_clkout1(ddr3_0_c0_ddr3_ui_clk),
        .addn_ui_clkout2(ddr4_0_addn_ui_clkout2),
        .c0_ddr4_act_n(ddr4_0_C0_DDR4_ACT_N),
        .c0_ddr4_adr(ddr4_0_C0_DDR4_ADR),
        .c0_ddr4_aresetn(rst_clk_wiz_1_100M_peripheral_aresetn),
        .c0_ddr4_ba(ddr4_0_C0_DDR4_BA),
        .c0_ddr4_bg(ddr4_0_C0_DDR4_BG),
        .c0_ddr4_ck_c(ddr4_0_C0_DDR4_CK_C),
        .c0_ddr4_ck_t(ddr4_0_C0_DDR4_CK_T),
        .c0_ddr4_cke(ddr4_0_C0_DDR4_CKE),
        .c0_ddr4_cs_n(ddr4_0_C0_DDR4_CS_N),
        .c0_ddr4_dm_dbi_n(ddr4_sdram_dm_n[7:0]),
        .c0_ddr4_dq(ddr4_sdram_dq[63:0]),
        .c0_ddr4_dqs_c(ddr4_sdram_dqs_c[7:0]),
        .c0_ddr4_dqs_t(ddr4_sdram_dqs_t[7:0]),
        .c0_ddr4_odt(ddr4_0_C0_DDR4_ODT),
        .c0_ddr4_reset_n(ddr4_0_C0_DDR4_RESET_N),
        .c0_ddr4_s_axi_araddr(axi_smc_M00_AXI_ARADDR),
        .c0_ddr4_s_axi_arburst(axi_smc_M00_AXI_ARBURST),
        .c0_ddr4_s_axi_arcache(axi_smc_M00_AXI_ARCACHE),
        .c0_ddr4_s_axi_arid(1'b0),
        .c0_ddr4_s_axi_arlen(axi_smc_M00_AXI_ARLEN),
        .c0_ddr4_s_axi_arlock(axi_smc_M00_AXI_ARLOCK),
        .c0_ddr4_s_axi_arprot(axi_smc_M00_AXI_ARPROT),
        .c0_ddr4_s_axi_arqos(axi_smc_M00_AXI_ARQOS),
        .c0_ddr4_s_axi_arready(axi_smc_M00_AXI_ARREADY),
        .c0_ddr4_s_axi_arsize(axi_smc_M00_AXI_ARSIZE),
        .c0_ddr4_s_axi_arvalid(axi_smc_M00_AXI_ARVALID),
        .c0_ddr4_s_axi_awaddr(axi_smc_M00_AXI_AWADDR),
        .c0_ddr4_s_axi_awburst(axi_smc_M00_AXI_AWBURST),
        .c0_ddr4_s_axi_awcache(axi_smc_M00_AXI_AWCACHE),
        .c0_ddr4_s_axi_awid(1'b0),
        .c0_ddr4_s_axi_awlen(axi_smc_M00_AXI_AWLEN),
        .c0_ddr4_s_axi_awlock(axi_smc_M00_AXI_AWLOCK),
        .c0_ddr4_s_axi_awprot(axi_smc_M00_AXI_AWPROT),
        .c0_ddr4_s_axi_awqos(axi_smc_M00_AXI_AWQOS),
        .c0_ddr4_s_axi_awready(axi_smc_M00_AXI_AWREADY),
        .c0_ddr4_s_axi_awsize(axi_smc_M00_AXI_AWSIZE),
        .c0_ddr4_s_axi_awvalid(axi_smc_M00_AXI_AWVALID),
        .c0_ddr4_s_axi_bready(axi_smc_M00_AXI_BREADY),
        .c0_ddr4_s_axi_bresp(axi_smc_M00_AXI_BRESP),
        .c0_ddr4_s_axi_bvalid(axi_smc_M00_AXI_BVALID),
        .c0_ddr4_s_axi_rdata(axi_smc_M00_AXI_RDATA),
        .c0_ddr4_s_axi_rlast(axi_smc_M00_AXI_RLAST),
        .c0_ddr4_s_axi_rready(axi_smc_M00_AXI_RREADY),
        .c0_ddr4_s_axi_rresp(axi_smc_M00_AXI_RRESP),
        .c0_ddr4_s_axi_rvalid(axi_smc_M00_AXI_RVALID),
        .c0_ddr4_s_axi_wdata(axi_smc_M00_AXI_WDATA),
        .c0_ddr4_s_axi_wlast(axi_smc_M00_AXI_WLAST),
        .c0_ddr4_s_axi_wready(axi_smc_M00_AXI_WREADY),
        .c0_ddr4_s_axi_wstrb(axi_smc_M00_AXI_WSTRB),
        .c0_ddr4_s_axi_wvalid(axi_smc_M00_AXI_WVALID),
        .c0_ddr4_ui_clk(ddr4_0_c0_ddr4_ui_clk),
        .c0_sys_clk_n(default_sysclk_300_1_CLK_N),
        .c0_sys_clk_p(default_sysclk_300_1_CLK_P),
        .sys_rst(reset_1));
  design_1_eight_3_encode_0_0 eight_3_encode_0
       (.din(axi_quad_spi_0_ss_o),
        .dout(eight_3_encode_0_dout));
  design_1_elapsed_time_0_0 elapsed_time_0
       (.clk0(clk_wiz_0_clk_out1),
        .clk1(clk_wiz_0_clk_out2),
        .clk2(clk_wiz_0_clk_out3),
        .clk3(clk_wiz_0_clk_out4),
        .elapsed_time(elapsed_time_0_elapsed_time),
        .hold(TP3X4_datarx_0_hold_ET),
        .reset(reset_sync_0_res_out_n));
  design_1_xlslice_0_0 gpio_slice_0
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(xlslice_0_Dout));
  design_1_xlslice_0_1 gpio_slice_1
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_1_Dout));
  design_1_gpio_slice_8_4_0 gpio_slice_12_10
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_10_9_Dout));
  design_1_gpio_slice_14_0 gpio_slice_13
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_13_Dout));
  design_1_gpio_slice_11_10_0 gpio_slice_14
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_14_Dout));
  design_1_gpio_slice_13_0 gpio_slice_15
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_15_Dout));
  design_1_gpio_slice_13_1 gpio_slice_17_16
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_17_16_Dout));
  design_1_gpio_slice_1_0 gpio_slice_2
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_2_Dout));
  design_1_gpio_slice_17_16_0 gpio_slice_25_18
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_25_18_Dout));
  design_1_gpio_slice_25_18_0 gpio_slice_26
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_26_Dout));
  design_1_gpio_slice_26_0 gpio_slice_27
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_27_Dout));
  design_1_gpio_slice_2_0 gpio_slice_3
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_3_Dout1));
  design_1_gpio_slice_3_0 gpio_slice_8_4
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_4_Dout));
  design_1_gpio_slice_7_4_0 gpio_slice_9
       (.Din(axi_gpio_0_gpio_io_o),
        .Dout(gpio_slice_9_Dout));
  design_1_util_reduced_logic_0_0 inverter
       (.Op1(xlconcat_0_dout),
        .Res(util_reduced_logic_0_Res));
  design_1_xlconstant_2_0 logic_one
       (.dout(logic_one_dout));
  design_1_mdm_1_0 mdm_1
       (.Dbg_Capture_0(microblaze_0_debug_CAPTURE),
        .Dbg_Clk_0(microblaze_0_debug_CLK),
        .Dbg_Disable_0(microblaze_0_debug_DISABLE),
        .Dbg_Reg_En_0(microblaze_0_debug_REG_EN),
        .Dbg_Rst_0(microblaze_0_debug_RST),
        .Dbg_Shift_0(microblaze_0_debug_SHIFT),
        .Dbg_TDI_0(microblaze_0_debug_TDI),
        .Dbg_TDO_0(microblaze_0_debug_TDO),
        .Dbg_Update_0(microblaze_0_debug_UPDATE),
        .Debug_SYS_Rst(mdm_1_debug_sys_rst));
  (* BMM_INFO_PROCESSOR = "microblaze-le > design_1 microblaze_0_local_memory/dlmb_bram_if_cntlr" *) 
  (* KEEP_HIERARCHY = "yes" *) 
  design_1_microblaze_0_0 microblaze_0
       (.Byte_Enable(microblaze_0_dlmb_1_BE),
        .Clk(ddr3_0_c0_ddr3_ui_clk),
        .DCE(microblaze_0_dlmb_1_CE),
        .DReady(microblaze_0_dlmb_1_READY),
        .DUE(microblaze_0_dlmb_1_UE),
        .DWait(microblaze_0_dlmb_1_WAIT),
        .D_AS(microblaze_0_dlmb_1_ADDRSTROBE),
        .Data_Addr(microblaze_0_dlmb_1_ABUS),
        .Data_Read(microblaze_0_dlmb_1_READDBUS),
        .Data_Write(microblaze_0_dlmb_1_WRITEDBUS),
        .Dbg_Capture(microblaze_0_debug_CAPTURE),
        .Dbg_Clk(microblaze_0_debug_CLK),
        .Dbg_Disable(microblaze_0_debug_DISABLE),
        .Dbg_Reg_En(microblaze_0_debug_REG_EN),
        .Dbg_Shift(microblaze_0_debug_SHIFT),
        .Dbg_TDI(microblaze_0_debug_TDI),
        .Dbg_TDO(microblaze_0_debug_TDO),
        .Dbg_Update(microblaze_0_debug_UPDATE),
        .Debug_Rst(microblaze_0_debug_RST),
        .ICE(microblaze_0_ilmb_1_CE),
        .IFetch(microblaze_0_ilmb_1_READSTROBE),
        .IReady(microblaze_0_ilmb_1_READY),
        .IUE(microblaze_0_ilmb_1_UE),
        .IWAIT(microblaze_0_ilmb_1_WAIT),
        .I_AS(microblaze_0_ilmb_1_ADDRSTROBE),
        .Instr(microblaze_0_ilmb_1_READDBUS),
        .Instr_Addr(microblaze_0_ilmb_1_ABUS),
        .Interrupt(axi_intc_0_interrupt_INTERRUPT),
        .Interrupt_Address({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_AXI_DC_ARADDR(microblaze_0_M_AXI_DC_ARADDR),
        .M_AXI_DC_ARBURST(microblaze_0_M_AXI_DC_ARBURST),
        .M_AXI_DC_ARCACHE(microblaze_0_M_AXI_DC_ARCACHE),
        .M_AXI_DC_ARLEN(microblaze_0_M_AXI_DC_ARLEN),
        .M_AXI_DC_ARLOCK(microblaze_0_M_AXI_DC_ARLOCK),
        .M_AXI_DC_ARPROT(microblaze_0_M_AXI_DC_ARPROT),
        .M_AXI_DC_ARQOS(microblaze_0_M_AXI_DC_ARQOS),
        .M_AXI_DC_ARREADY(microblaze_0_M_AXI_DC_ARREADY),
        .M_AXI_DC_ARSIZE(microblaze_0_M_AXI_DC_ARSIZE),
        .M_AXI_DC_ARVALID(microblaze_0_M_AXI_DC_ARVALID),
        .M_AXI_DC_AWADDR(microblaze_0_M_AXI_DC_AWADDR),
        .M_AXI_DC_AWBURST(microblaze_0_M_AXI_DC_AWBURST),
        .M_AXI_DC_AWCACHE(microblaze_0_M_AXI_DC_AWCACHE),
        .M_AXI_DC_AWLEN(microblaze_0_M_AXI_DC_AWLEN),
        .M_AXI_DC_AWLOCK(microblaze_0_M_AXI_DC_AWLOCK),
        .M_AXI_DC_AWPROT(microblaze_0_M_AXI_DC_AWPROT),
        .M_AXI_DC_AWQOS(microblaze_0_M_AXI_DC_AWQOS),
        .M_AXI_DC_AWREADY(microblaze_0_M_AXI_DC_AWREADY),
        .M_AXI_DC_AWSIZE(microblaze_0_M_AXI_DC_AWSIZE),
        .M_AXI_DC_AWVALID(microblaze_0_M_AXI_DC_AWVALID),
        .M_AXI_DC_BID(1'b0),
        .M_AXI_DC_BREADY(microblaze_0_M_AXI_DC_BREADY),
        .M_AXI_DC_BRESP(microblaze_0_M_AXI_DC_BRESP),
        .M_AXI_DC_BVALID(microblaze_0_M_AXI_DC_BVALID),
        .M_AXI_DC_RDATA(microblaze_0_M_AXI_DC_RDATA),
        .M_AXI_DC_RID(1'b0),
        .M_AXI_DC_RLAST(microblaze_0_M_AXI_DC_RLAST),
        .M_AXI_DC_RREADY(microblaze_0_M_AXI_DC_RREADY),
        .M_AXI_DC_RRESP(microblaze_0_M_AXI_DC_RRESP),
        .M_AXI_DC_RVALID(microblaze_0_M_AXI_DC_RVALID),
        .M_AXI_DC_WDATA(microblaze_0_M_AXI_DC_WDATA),
        .M_AXI_DC_WLAST(microblaze_0_M_AXI_DC_WLAST),
        .M_AXI_DC_WREADY(microblaze_0_M_AXI_DC_WREADY),
        .M_AXI_DC_WSTRB(microblaze_0_M_AXI_DC_WSTRB),
        .M_AXI_DC_WVALID(microblaze_0_M_AXI_DC_WVALID),
        .M_AXI_DP_ARADDR(microblaze_0_M_AXI_DP_ARADDR),
        .M_AXI_DP_ARPROT(microblaze_0_M_AXI_DP_ARPROT),
        .M_AXI_DP_ARREADY(microblaze_0_M_AXI_DP_ARREADY),
        .M_AXI_DP_ARVALID(microblaze_0_M_AXI_DP_ARVALID),
        .M_AXI_DP_AWADDR(microblaze_0_M_AXI_DP_AWADDR),
        .M_AXI_DP_AWPROT(microblaze_0_M_AXI_DP_AWPROT),
        .M_AXI_DP_AWREADY(microblaze_0_M_AXI_DP_AWREADY),
        .M_AXI_DP_AWVALID(microblaze_0_M_AXI_DP_AWVALID),
        .M_AXI_DP_BREADY(microblaze_0_M_AXI_DP_BREADY),
        .M_AXI_DP_BRESP(microblaze_0_M_AXI_DP_BRESP),
        .M_AXI_DP_BVALID(microblaze_0_M_AXI_DP_BVALID),
        .M_AXI_DP_RDATA(microblaze_0_M_AXI_DP_RDATA),
        .M_AXI_DP_RREADY(microblaze_0_M_AXI_DP_RREADY),
        .M_AXI_DP_RRESP(microblaze_0_M_AXI_DP_RRESP),
        .M_AXI_DP_RVALID(microblaze_0_M_AXI_DP_RVALID),
        .M_AXI_DP_WDATA(microblaze_0_M_AXI_DP_WDATA),
        .M_AXI_DP_WREADY(microblaze_0_M_AXI_DP_WREADY),
        .M_AXI_DP_WSTRB(microblaze_0_M_AXI_DP_WSTRB),
        .M_AXI_DP_WVALID(microblaze_0_M_AXI_DP_WVALID),
        .M_AXI_IC_ARADDR(microblaze_0_M_AXI_IC_ARADDR),
        .M_AXI_IC_ARBURST(microblaze_0_M_AXI_IC_ARBURST),
        .M_AXI_IC_ARCACHE(microblaze_0_M_AXI_IC_ARCACHE),
        .M_AXI_IC_ARLEN(microblaze_0_M_AXI_IC_ARLEN),
        .M_AXI_IC_ARLOCK(microblaze_0_M_AXI_IC_ARLOCK),
        .M_AXI_IC_ARPROT(microblaze_0_M_AXI_IC_ARPROT),
        .M_AXI_IC_ARQOS(microblaze_0_M_AXI_IC_ARQOS),
        .M_AXI_IC_ARREADY(microblaze_0_M_AXI_IC_ARREADY),
        .M_AXI_IC_ARSIZE(microblaze_0_M_AXI_IC_ARSIZE),
        .M_AXI_IC_ARVALID(microblaze_0_M_AXI_IC_ARVALID),
        .M_AXI_IC_AWREADY(1'b0),
        .M_AXI_IC_BID(1'b0),
        .M_AXI_IC_BRESP({1'b0,1'b0}),
        .M_AXI_IC_BVALID(1'b0),
        .M_AXI_IC_RDATA(microblaze_0_M_AXI_IC_RDATA),
        .M_AXI_IC_RID(1'b0),
        .M_AXI_IC_RLAST(microblaze_0_M_AXI_IC_RLAST),
        .M_AXI_IC_RREADY(microblaze_0_M_AXI_IC_RREADY),
        .M_AXI_IC_RRESP(microblaze_0_M_AXI_IC_RRESP),
        .M_AXI_IC_RVALID(microblaze_0_M_AXI_IC_RVALID),
        .M_AXI_IC_WREADY(1'b0),
        .Read_Strobe(microblaze_0_dlmb_1_READSTROBE),
        .Reset(rst_clk_wiz_1_100M_mb_reset),
        .Write_Strobe(microblaze_0_dlmb_1_WRITESTROBE));
  microblaze_0_local_memory_imp_1K0VQXK microblaze_0_local_memory
       (.DLMB_abus(microblaze_0_dlmb_1_ABUS),
        .DLMB_addrstrobe(microblaze_0_dlmb_1_ADDRSTROBE),
        .DLMB_be(microblaze_0_dlmb_1_BE),
        .DLMB_ce(microblaze_0_dlmb_1_CE),
        .DLMB_readdbus(microblaze_0_dlmb_1_READDBUS),
        .DLMB_readstrobe(microblaze_0_dlmb_1_READSTROBE),
        .DLMB_ready(microblaze_0_dlmb_1_READY),
        .DLMB_ue(microblaze_0_dlmb_1_UE),
        .DLMB_wait(microblaze_0_dlmb_1_WAIT),
        .DLMB_writedbus(microblaze_0_dlmb_1_WRITEDBUS),
        .DLMB_writestrobe(microblaze_0_dlmb_1_WRITESTROBE),
        .ILMB_abus(microblaze_0_ilmb_1_ABUS),
        .ILMB_addrstrobe(microblaze_0_ilmb_1_ADDRSTROBE),
        .ILMB_ce(microblaze_0_ilmb_1_CE),
        .ILMB_readdbus(microblaze_0_ilmb_1_READDBUS),
        .ILMB_readstrobe(microblaze_0_ilmb_1_READSTROBE),
        .ILMB_ready(microblaze_0_ilmb_1_READY),
        .ILMB_ue(microblaze_0_ilmb_1_UE),
        .ILMB_wait(microblaze_0_ilmb_1_WAIT),
        .LMB_Clk(ddr3_0_c0_ddr3_ui_clk),
        .SYS_Rst(rst_clk_wiz_1_100M_bus_struct_reset));
  design_1_obuf_spiclk_0 obuf_asic_rst
       (.OBUF_DS_N(obuf_asic_rst_OBUF_DS_N),
        .OBUF_DS_P(obuf_asic_rst_OBUF_DS_P),
        .OBUF_IN(xlslice_0_Dout));
  design_1_obuf_asic_rst_0 obuf_epp
       (.OBUF_DS_N(obuf_epp_OBUF_DS_N),
        .OBUF_DS_P(obuf_epp_OBUF_DS_P),
        .OBUF_IN(gpio_slice_1_Dout));
  design_1_obuf_epp_0 obuf_ext_tp
       (.OBUF_DS_N(obuf_epp1_OBUF_DS_N),
        .OBUF_DS_P(obuf_epp1_OBUF_DS_P),
        .OBUF_IN(gpio_slice_2_Dout));
  design_1_obuf_shutter_0 obuf_refclk
       (.OBUF_DS_N(obuf_refclk_OBUF_DS_N),
        .OBUF_DS_P(obuf_refclk_OBUF_DS_P),
        .OBUF_IN(timepix3_command_out_0_refclk_40));
  design_1_obuf_refclk_0 obuf_serclk
       (.OBUF_DS_N(obuf_serclk_OBUF_DS_N),
        .OBUF_DS_P(obuf_serclk_OBUF_DS_P),
        .OBUF_IN(timepix3_command_out_0_ser_clk_out));
  design_1_util_ds_buf_0_0 obuf_shutter
       (.OBUF_DS_N(obuf_shutter_OBUF_DS_N),
        .OBUF_DS_P(obuf_shutter_OBUF_DS_P),
        .OBUF_IN(timepix_shutter_0_shutter));
  design_1_obuf_shutter_1 obuf_spiclk
       (.OBUF_DS_N(obuf_spiclk_OBUF_DS_N),
        .OBUF_DS_P(obuf_spiclk_OBUF_DS_P),
        .OBUF_IN(axi_quad_spi_0_sck_o));
  design_1_obuf_shutter_2 obuf_t0sync
       (.OBUF_DS_N(obuf_t0sync_OBUF_DS_N),
        .OBUF_DS_P(obuf_t0sync_OBUF_DS_P),
        .OBUF_IN(reset_sync_0_res_out_n));
  design_1_pll_mon_mux_0_0 pll_mon_mux_0
       (.in_n(in_n_0_1),
        .in_p(in_p_0_1),
        .sel(gpio_slice_17_16_Dout),
        .sig_out(pll_mon_mux_0_sig_out));
  design_1_reset_sync_0_0 reset_sync_0
       (.clk(ddr4_0_addn_ui_clkout2),
        .res_in(gpio_slice_3_Dout1),
        .res_out_n(reset_sync_0_res_out_n));
  design_1_rst_clk_wiz_1_100M_0 rst_clk_wiz_1_100M
       (.aux_reset_in(1'b1),
        .bus_struct_reset(rst_clk_wiz_1_100M_bus_struct_reset),
        .dcm_locked(1'b1),
        .ext_reset_in(reset_1),
        .interconnect_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .mb_debug_sys_rst(mdm_1_debug_sys_rst),
        .mb_reset(rst_clk_wiz_1_100M_mb_reset),
        .peripheral_aresetn(rst_clk_wiz_1_100M_peripheral_aresetn),
        .peripheral_reset(rst_clk_wiz_1_100M_peripheral_reset),
        .slowest_sync_clk(ddr3_0_c0_ddr3_ui_clk));
  design_1_xlslice_0_2 slice_2_1_a
       (.Din(TP3X4_datarx_0_testpoints),
        .Dout(slice_2_1_a_Dout));
  design_1_slice_2_1_a_0 slice_2_1_b
       (.Din(TP3X4_datarx_1_testpoints),
        .Dout(slice_2_1_b_Dout));
  design_1_slice_2_1_a_1 slice_2_1_c
       (.Din(TP3X4_datarx_2_testpoints));
  design_1_slice_2_1_a_2 slice_2_1_d
       (.Din(TP3X4_datarx_3_testpoints));
  design_1_system_management_wiz_0_0 system_management_wiz_0
       (.s_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr(axi_smc_M13_AXI_ARADDR),
        .s_axi_aresetn(rst_ddr4_0_100M_peripheral_aresetn),
        .s_axi_arready(axi_smc_M13_AXI_ARREADY),
        .s_axi_arvalid(axi_smc_M13_AXI_ARVALID),
        .s_axi_awaddr(axi_smc_M13_AXI_AWADDR),
        .s_axi_awready(axi_smc_M13_AXI_AWREADY),
        .s_axi_awvalid(axi_smc_M13_AXI_AWVALID),
        .s_axi_bready(axi_smc_M13_AXI_BREADY),
        .s_axi_bresp(axi_smc_M13_AXI_BRESP),
        .s_axi_bvalid(axi_smc_M13_AXI_BVALID),
        .s_axi_rdata(axi_smc_M13_AXI_RDATA),
        .s_axi_rready(axi_smc_M13_AXI_RREADY),
        .s_axi_rresp(axi_smc_M13_AXI_RRESP),
        .s_axi_rvalid(axi_smc_M13_AXI_RVALID),
        .s_axi_wdata(axi_smc_M13_AXI_WDATA),
        .s_axi_wready(axi_smc_M13_AXI_WREADY),
        .s_axi_wstrb(axi_smc_M13_AXI_WSTRB),
        .s_axi_wvalid(axi_smc_M13_AXI_WVALID));
  design_1_xlconcat_1_0 testpoint_concat
       (.In0(timepix3_command_out_0_serial_data_out),
        .In1(timepix3_command_out_0_data_enable_out),
        .In2(timepix_shutter_0_shutter),
        .In3(axis_switch_0_s_decode_err));
  design_1_timepix3_command_out_0_0 timepix3_command_out_0
       (.data_enable_out(timepix3_command_out_0_data_enable_out),
        .hw_trig44(timepix_shutter_0_trigger_out),
        .hw_trig46(timepix_shutter_0_shutter),
        .refclk_40(timepix3_command_out_0_refclk_40),
        .reset_44_timer(reset_sync_0_res_out_n),
        .s00_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s00_axi_araddr(axi_smc_M01_AXI_ARADDR),
        .s00_axi_aresetn(rst_clk_wiz_1_100M_peripheral_aresetn),
        .s00_axi_arprot(axi_smc_M01_AXI_ARPROT),
        .s00_axi_arready(axi_smc_M01_AXI_ARREADY),
        .s00_axi_arvalid(axi_smc_M01_AXI_ARVALID),
        .s00_axi_awaddr(axi_smc_M01_AXI_AWADDR),
        .s00_axi_awprot(axi_smc_M01_AXI_AWPROT),
        .s00_axi_awready(axi_smc_M01_AXI_AWREADY),
        .s00_axi_awvalid(axi_smc_M01_AXI_AWVALID),
        .s00_axi_bready(axi_smc_M01_AXI_BREADY),
        .s00_axi_bresp(axi_smc_M01_AXI_BRESP),
        .s00_axi_bvalid(axi_smc_M01_AXI_BVALID),
        .s00_axi_rdata(axi_smc_M01_AXI_RDATA),
        .s00_axi_rready(axi_smc_M01_AXI_RREADY),
        .s00_axi_rresp(axi_smc_M01_AXI_RRESP),
        .s00_axi_rvalid(axi_smc_M01_AXI_RVALID),
        .s00_axi_wdata(axi_smc_M01_AXI_WDATA),
        .s00_axi_wready(axi_smc_M01_AXI_WREADY),
        .s00_axi_wstrb(axi_smc_M01_AXI_WSTRB),
        .s00_axi_wvalid(axi_smc_M01_AXI_WVALID),
        .send_44_on_trig(gpio_slice_27_Dout),
        .ser_clk_out(timepix3_command_out_0_ser_clk_out),
        .serial_clk(ddr4_0_addn_ui_clkout2),
        .serial_data_out(timepix3_command_out_0_serial_data_out));
  design_1_timepix_shutter_0_0 timepix_shutter_0
       (.ext_trigger_in(ext_trigger_in_0_1),
        .s00_axi_aclk(ddr3_0_c0_ddr3_ui_clk),
        .s00_axi_araddr(axi_smc_M02_AXI_ARADDR),
        .s00_axi_aresetn(rst_clk_wiz_1_100M_peripheral_aresetn),
        .s00_axi_arprot(axi_smc_M02_AXI_ARPROT),
        .s00_axi_arready(axi_smc_M02_AXI_ARREADY),
        .s00_axi_arvalid(axi_smc_M02_AXI_ARVALID),
        .s00_axi_awaddr(axi_smc_M02_AXI_AWADDR),
        .s00_axi_awprot(axi_smc_M02_AXI_AWPROT),
        .s00_axi_awready(axi_smc_M02_AXI_AWREADY),
        .s00_axi_awvalid(axi_smc_M02_AXI_AWVALID),
        .s00_axi_bready(axi_smc_M02_AXI_BREADY),
        .s00_axi_bresp(axi_smc_M02_AXI_BRESP),
        .s00_axi_bvalid(axi_smc_M02_AXI_BVALID),
        .s00_axi_rdata(axi_smc_M02_AXI_RDATA),
        .s00_axi_rready(axi_smc_M02_AXI_RREADY),
        .s00_axi_rresp(axi_smc_M02_AXI_RRESP),
        .s00_axi_rvalid(axi_smc_M02_AXI_RVALID),
        .s00_axi_wdata(axi_smc_M02_AXI_WDATA),
        .s00_axi_wready(axi_smc_M02_AXI_WREADY),
        .s00_axi_wstrb(axi_smc_M02_AXI_WSTRB),
        .s00_axi_wvalid(axi_smc_M02_AXI_WVALID),
        .shutter(timepix_shutter_0_shutter),
        .trig_out_unsync(Net),
        .trigger_out(timepix_shutter_0_trigger_out));
  design_1_fifo_generator_0_0 transmit_fifo
       (.m_axis_tdata(transmit_fifo_M_AXIS_TDATA),
        .m_axis_tkeep(transmit_fifo_M_AXIS_TKEEP),
        .m_axis_tlast(transmit_fifo_M_AXIS_TLAST),
        .m_axis_tready(transmit_fifo_M_AXIS_TREADY),
        .m_axis_tvalid(transmit_fifo_M_AXIS_TVALID),
        .s_aclk(xxv_ethernet_0_tx_clk_out_1),
        .s_aresetn(util_reduced_logic_0_Res),
        .s_axis_tdata(axis_switch_0_M00_AXIS_TDATA),
        .s_axis_tkeep(axis_switch_0_M00_AXIS_TKEEP),
        .s_axis_tlast(axis_switch_0_M00_AXIS_TLAST),
        .s_axis_tready(axis_switch_0_M00_AXIS_TREADY),
        .s_axis_tvalid(axis_switch_0_M00_AXIS_TVALID));
  design_1_util_reduced_logic_0_2 util_reduced_logic_0
       (.Op1(xlconcat_6_dout),
        .Res(TP3X4_datarx_0_hold_ET));
  design_1_xlconcat_0_0 xlconcat_0
       (.In0(xxv_ethernet_0_user_tx_reset_0),
        .In1(logic_one_dout),
        .dout(xlconcat_0_dout));
  design_1_xlconcat_2_0 xlconcat_2
       (.In0(slice_2_1_a_Dout),
        .In1(slice_2_1_b_Dout),
        .In2(xlconcat_4_dout),
        .dout(xlconcat_2_dout));
  design_1_xlconcat_4_0 xlconcat_4
       (.In0(TP3X4_datarx_0_hold_ET),
        .In1(xlslice_0_Dout1),
        .dout(xlconcat_4_dout));
  design_1_xlconcat_5_0 xlconcat_5
       (.In0(timepix_shutter_0_shutter),
        .In1(axi_timer_0_interrupt),
        .dout(xlconcat_5_dout));
  design_1_xlconcat_6_0 xlconcat_6
       (.In0(TP3X4_datarx_0_hold_ET1),
        .In1(TP3X4_datarx_1_hold_ET),
        .In2(TP3X4_datarx_2_hold_ET),
        .In3(TP3X4_datarx_3_hold_ET),
        .dout(xlconcat_6_dout));
  design_1_xlconstant_0_0 xlconstant_0
       (.dout(xlconstant_0_dout));
  design_1_xlconstant_2_1 xlconstant_2
       (.dout(xlconstant_2_dout));
  design_1_xlconstant_3_0 xlconstant_3
       (.dout(xlconstant_3_dout));
  design_1_xlslice_0_3 xlslice_0
       (.Din(elapsed_time_0_elapsed_time),
        .Dout(xlslice_0_Dout1));
  design_1_xlslice_7_0_0 xlslice_15_8
       (.Din(axi_gpio_0_gpio2_io_o),
        .Dout(xlslice_7_1_Dout));
  design_1_xlslice_7_0_1 xlslice_23_16
       (.Din(axi_gpio_0_gpio2_io_o),
        .Dout(xlslice_23_16_Dout));
  design_1_xlslice_23_16_0 xlslice_31_24
       (.Din(axi_gpio_0_gpio2_io_o),
        .Dout(xlslice_23_17_Dout));
  design_1_xlslice_1_0 xlslice_7_0
       (.Din(axi_gpio_0_gpio2_io_o),
        .Dout(xlslice_7_0_Dout));
  design_1_xxv_ethernet_0_0 xxv_ethernet_0
       (.ctl_tx_send_idle_0(gpio_slice_14_Dout),
        .ctl_tx_send_lfi_0(gpio_slice_15_Dout),
        .ctl_tx_send_rfi_0(gpio_slice_13_Dout),
        .dclk(ddr3_0_c0_ddr3_ui_clk),
        .gt_refclk_n(user_prog_clock_1_CLK_N),
        .gt_refclk_p(user_prog_clock_1_CLK_P),
        .gt_rxn_in(xxv_ethernet_0_gt_serial_port_GRX_N),
        .gt_rxp_in(xxv_ethernet_0_gt_serial_port_GRX_P),
        .gt_txn_out(xxv_ethernet_0_gt_serial_port_GTX_N),
        .gt_txp_out(xxv_ethernet_0_gt_serial_port_GTX_P),
        .gtwiz_reset_rx_datapath_0(rst_clk_wiz_1_100M_peripheral_reset),
        .gtwiz_reset_tx_datapath_0(rst_clk_wiz_1_100M_peripheral_reset),
        .pm_tick_0(1'b0),
        .qpllreset_in_0(rst_clk_wiz_1_100M_peripheral_reset),
        .rx_axis_tdata_0(xxv_ethernet_0_axis_rx_1_TDATA),
        .rx_axis_tkeep_0(xxv_ethernet_0_axis_rx_1_TKEEP),
        .rx_axis_tlast_0(xxv_ethernet_0_axis_rx_1_TLAST),
        .rx_axis_tuser_0(xxv_ethernet_0_axis_rx_1_TUSER),
        .rx_axis_tvalid_0(xxv_ethernet_0_axis_rx_1_TVALID),
        .rx_clk_out_0(xxv_ethernet_0_rx_clk_out_0),
        .rx_core_clk_0(xxv_ethernet_0_rx_clk_out_0),
        .rx_reset_0(rst_clk_wiz_1_100M_peripheral_reset),
        .rxoutclksel_in_0(xlconstant_2_dout),
        .s_axi_aclk_0(ddr3_0_c0_ddr3_ui_clk),
        .s_axi_araddr_0(axi_smc_M03_AXI_ARADDR),
        .s_axi_aresetn_0(rst_clk_wiz_1_100M_peripheral_aresetn),
        .s_axi_arready_0(axi_smc_M03_AXI_ARREADY),
        .s_axi_arvalid_0(axi_smc_M03_AXI_ARVALID),
        .s_axi_awaddr_0(axi_smc_M03_AXI_AWADDR),
        .s_axi_awready_0(axi_smc_M03_AXI_AWREADY),
        .s_axi_awvalid_0(axi_smc_M03_AXI_AWVALID),
        .s_axi_bready_0(axi_smc_M03_AXI_BREADY),
        .s_axi_bresp_0(axi_smc_M03_AXI_BRESP),
        .s_axi_bvalid_0(axi_smc_M03_AXI_BVALID),
        .s_axi_rdata_0(axi_smc_M03_AXI_RDATA),
        .s_axi_rready_0(axi_smc_M03_AXI_RREADY),
        .s_axi_rresp_0(axi_smc_M03_AXI_RRESP),
        .s_axi_rvalid_0(axi_smc_M03_AXI_RVALID),
        .s_axi_wdata_0(axi_smc_M03_AXI_WDATA),
        .s_axi_wready_0(axi_smc_M03_AXI_WREADY),
        .s_axi_wstrb_0(axi_smc_M03_AXI_WSTRB),
        .s_axi_wvalid_0(axi_smc_M03_AXI_WVALID),
        .sys_reset(rst_clk_wiz_1_100M_peripheral_reset),
        .tx_axis_tdata_0(transmit_fifo_M_AXIS_TDATA),
        .tx_axis_tkeep_0(transmit_fifo_M_AXIS_TKEEP),
        .tx_axis_tlast_0(transmit_fifo_M_AXIS_TLAST),
        .tx_axis_tready_0(transmit_fifo_M_AXIS_TREADY),
        .tx_axis_tuser_0(1'b0),
        .tx_axis_tvalid_0(transmit_fifo_M_AXIS_TVALID),
        .tx_clk_out_0(xxv_ethernet_0_tx_clk_out_1),
        .tx_preamblein_0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .tx_reset_0(rst_clk_wiz_1_100M_peripheral_reset),
        .txoutclksel_in_0(xlconstant_2_dout),
        .user_tx_reset_0(xxv_ethernet_0_user_tx_reset_0));
endmodule

module microblaze_0_local_memory_imp_1K0VQXK
   (DLMB_abus,
    DLMB_addrstrobe,
    DLMB_be,
    DLMB_ce,
    DLMB_readdbus,
    DLMB_readstrobe,
    DLMB_ready,
    DLMB_ue,
    DLMB_wait,
    DLMB_writedbus,
    DLMB_writestrobe,
    ILMB_abus,
    ILMB_addrstrobe,
    ILMB_ce,
    ILMB_readdbus,
    ILMB_readstrobe,
    ILMB_ready,
    ILMB_ue,
    ILMB_wait,
    LMB_Clk,
    SYS_Rst);
  input [0:31]DLMB_abus;
  input DLMB_addrstrobe;
  input [0:3]DLMB_be;
  output DLMB_ce;
  output [0:31]DLMB_readdbus;
  input DLMB_readstrobe;
  output DLMB_ready;
  output DLMB_ue;
  output DLMB_wait;
  input [0:31]DLMB_writedbus;
  input DLMB_writestrobe;
  input [0:31]ILMB_abus;
  input ILMB_addrstrobe;
  output ILMB_ce;
  output [0:31]ILMB_readdbus;
  input ILMB_readstrobe;
  output ILMB_ready;
  output ILMB_ue;
  output ILMB_wait;
  input LMB_Clk;
  input SYS_Rst;

  wire SYS_Rst_1;
  wire microblaze_0_Clk;
  wire [0:31]microblaze_0_dlmb_ABUS;
  wire microblaze_0_dlmb_ADDRSTROBE;
  wire [0:3]microblaze_0_dlmb_BE;
  wire microblaze_0_dlmb_CE;
  wire [0:31]microblaze_0_dlmb_READDBUS;
  wire microblaze_0_dlmb_READSTROBE;
  wire microblaze_0_dlmb_READY;
  wire microblaze_0_dlmb_UE;
  wire microblaze_0_dlmb_WAIT;
  wire [0:31]microblaze_0_dlmb_WRITEDBUS;
  wire microblaze_0_dlmb_WRITESTROBE;
  wire [0:31]microblaze_0_dlmb_bus_ABUS;
  wire microblaze_0_dlmb_bus_ADDRSTROBE;
  wire [0:3]microblaze_0_dlmb_bus_BE;
  wire microblaze_0_dlmb_bus_CE;
  wire [0:31]microblaze_0_dlmb_bus_READDBUS;
  wire microblaze_0_dlmb_bus_READSTROBE;
  wire microblaze_0_dlmb_bus_READY;
  wire microblaze_0_dlmb_bus_UE;
  wire microblaze_0_dlmb_bus_WAIT;
  wire [0:31]microblaze_0_dlmb_bus_WRITEDBUS;
  wire microblaze_0_dlmb_bus_WRITESTROBE;
  wire [0:31]microblaze_0_dlmb_cntlr_ADDR;
  wire microblaze_0_dlmb_cntlr_CLK;
  wire [0:31]microblaze_0_dlmb_cntlr_DIN;
  wire [31:0]microblaze_0_dlmb_cntlr_DOUT;
  wire microblaze_0_dlmb_cntlr_EN;
  wire microblaze_0_dlmb_cntlr_RST;
  wire [0:3]microblaze_0_dlmb_cntlr_WE;
  wire [0:31]microblaze_0_ilmb_ABUS;
  wire microblaze_0_ilmb_ADDRSTROBE;
  wire microblaze_0_ilmb_CE;
  wire [0:31]microblaze_0_ilmb_READDBUS;
  wire microblaze_0_ilmb_READSTROBE;
  wire microblaze_0_ilmb_READY;
  wire microblaze_0_ilmb_UE;
  wire microblaze_0_ilmb_WAIT;
  wire [0:31]microblaze_0_ilmb_bus_ABUS;
  wire microblaze_0_ilmb_bus_ADDRSTROBE;
  wire [0:3]microblaze_0_ilmb_bus_BE;
  wire microblaze_0_ilmb_bus_CE;
  wire [0:31]microblaze_0_ilmb_bus_READDBUS;
  wire microblaze_0_ilmb_bus_READSTROBE;
  wire microblaze_0_ilmb_bus_READY;
  wire microblaze_0_ilmb_bus_UE;
  wire microblaze_0_ilmb_bus_WAIT;
  wire [0:31]microblaze_0_ilmb_bus_WRITEDBUS;
  wire microblaze_0_ilmb_bus_WRITESTROBE;
  wire [0:31]microblaze_0_ilmb_cntlr_ADDR;
  wire microblaze_0_ilmb_cntlr_CLK;
  wire [0:31]microblaze_0_ilmb_cntlr_DIN;
  wire [31:0]microblaze_0_ilmb_cntlr_DOUT;
  wire microblaze_0_ilmb_cntlr_EN;
  wire microblaze_0_ilmb_cntlr_RST;
  wire [0:3]microblaze_0_ilmb_cntlr_WE;

  assign DLMB_ce = microblaze_0_dlmb_CE;
  assign DLMB_readdbus[0:31] = microblaze_0_dlmb_READDBUS;
  assign DLMB_ready = microblaze_0_dlmb_READY;
  assign DLMB_ue = microblaze_0_dlmb_UE;
  assign DLMB_wait = microblaze_0_dlmb_WAIT;
  assign ILMB_ce = microblaze_0_ilmb_CE;
  assign ILMB_readdbus[0:31] = microblaze_0_ilmb_READDBUS;
  assign ILMB_ready = microblaze_0_ilmb_READY;
  assign ILMB_ue = microblaze_0_ilmb_UE;
  assign ILMB_wait = microblaze_0_ilmb_WAIT;
  assign SYS_Rst_1 = SYS_Rst;
  assign microblaze_0_Clk = LMB_Clk;
  assign microblaze_0_dlmb_ABUS = DLMB_abus[0:31];
  assign microblaze_0_dlmb_ADDRSTROBE = DLMB_addrstrobe;
  assign microblaze_0_dlmb_BE = DLMB_be[0:3];
  assign microblaze_0_dlmb_READSTROBE = DLMB_readstrobe;
  assign microblaze_0_dlmb_WRITEDBUS = DLMB_writedbus[0:31];
  assign microblaze_0_dlmb_WRITESTROBE = DLMB_writestrobe;
  assign microblaze_0_ilmb_ABUS = ILMB_abus[0:31];
  assign microblaze_0_ilmb_ADDRSTROBE = ILMB_addrstrobe;
  assign microblaze_0_ilmb_READSTROBE = ILMB_readstrobe;
  (* BMM_INFO_ADDRESS_SPACE = "byte  0x00000000 32 > design_1 microblaze_0_local_memory/lmb_bram" *) 
  (* KEEP_HIERARCHY = "yes" *) 
  design_1_dlmb_bram_if_cntlr_0 dlmb_bram_if_cntlr
       (.BRAM_Addr_A(microblaze_0_dlmb_cntlr_ADDR),
        .BRAM_Clk_A(microblaze_0_dlmb_cntlr_CLK),
        .BRAM_Din_A({microblaze_0_dlmb_cntlr_DOUT[31],microblaze_0_dlmb_cntlr_DOUT[30],microblaze_0_dlmb_cntlr_DOUT[29],microblaze_0_dlmb_cntlr_DOUT[28],microblaze_0_dlmb_cntlr_DOUT[27],microblaze_0_dlmb_cntlr_DOUT[26],microblaze_0_dlmb_cntlr_DOUT[25],microblaze_0_dlmb_cntlr_DOUT[24],microblaze_0_dlmb_cntlr_DOUT[23],microblaze_0_dlmb_cntlr_DOUT[22],microblaze_0_dlmb_cntlr_DOUT[21],microblaze_0_dlmb_cntlr_DOUT[20],microblaze_0_dlmb_cntlr_DOUT[19],microblaze_0_dlmb_cntlr_DOUT[18],microblaze_0_dlmb_cntlr_DOUT[17],microblaze_0_dlmb_cntlr_DOUT[16],microblaze_0_dlmb_cntlr_DOUT[15],microblaze_0_dlmb_cntlr_DOUT[14],microblaze_0_dlmb_cntlr_DOUT[13],microblaze_0_dlmb_cntlr_DOUT[12],microblaze_0_dlmb_cntlr_DOUT[11],microblaze_0_dlmb_cntlr_DOUT[10],microblaze_0_dlmb_cntlr_DOUT[9],microblaze_0_dlmb_cntlr_DOUT[8],microblaze_0_dlmb_cntlr_DOUT[7],microblaze_0_dlmb_cntlr_DOUT[6],microblaze_0_dlmb_cntlr_DOUT[5],microblaze_0_dlmb_cntlr_DOUT[4],microblaze_0_dlmb_cntlr_DOUT[3],microblaze_0_dlmb_cntlr_DOUT[2],microblaze_0_dlmb_cntlr_DOUT[1],microblaze_0_dlmb_cntlr_DOUT[0]}),
        .BRAM_Dout_A(microblaze_0_dlmb_cntlr_DIN),
        .BRAM_EN_A(microblaze_0_dlmb_cntlr_EN),
        .BRAM_Rst_A(microblaze_0_dlmb_cntlr_RST),
        .BRAM_WEN_A(microblaze_0_dlmb_cntlr_WE),
        .LMB_ABus(microblaze_0_dlmb_bus_ABUS),
        .LMB_AddrStrobe(microblaze_0_dlmb_bus_ADDRSTROBE),
        .LMB_BE(microblaze_0_dlmb_bus_BE),
        .LMB_Clk(microblaze_0_Clk),
        .LMB_ReadStrobe(microblaze_0_dlmb_bus_READSTROBE),
        .LMB_Rst(SYS_Rst_1),
        .LMB_WriteDBus(microblaze_0_dlmb_bus_WRITEDBUS),
        .LMB_WriteStrobe(microblaze_0_dlmb_bus_WRITESTROBE),
        .Sl_CE(microblaze_0_dlmb_bus_CE),
        .Sl_DBus(microblaze_0_dlmb_bus_READDBUS),
        .Sl_Ready(microblaze_0_dlmb_bus_READY),
        .Sl_UE(microblaze_0_dlmb_bus_UE),
        .Sl_Wait(microblaze_0_dlmb_bus_WAIT));
  design_1_dlmb_v10_0 dlmb_v10
       (.LMB_ABus(microblaze_0_dlmb_bus_ABUS),
        .LMB_AddrStrobe(microblaze_0_dlmb_bus_ADDRSTROBE),
        .LMB_BE(microblaze_0_dlmb_bus_BE),
        .LMB_CE(microblaze_0_dlmb_CE),
        .LMB_Clk(microblaze_0_Clk),
        .LMB_ReadDBus(microblaze_0_dlmb_READDBUS),
        .LMB_ReadStrobe(microblaze_0_dlmb_bus_READSTROBE),
        .LMB_Ready(microblaze_0_dlmb_READY),
        .LMB_UE(microblaze_0_dlmb_UE),
        .LMB_Wait(microblaze_0_dlmb_WAIT),
        .LMB_WriteDBus(microblaze_0_dlmb_bus_WRITEDBUS),
        .LMB_WriteStrobe(microblaze_0_dlmb_bus_WRITESTROBE),
        .M_ABus(microblaze_0_dlmb_ABUS),
        .M_AddrStrobe(microblaze_0_dlmb_ADDRSTROBE),
        .M_BE(microblaze_0_dlmb_BE),
        .M_DBus(microblaze_0_dlmb_WRITEDBUS),
        .M_ReadStrobe(microblaze_0_dlmb_READSTROBE),
        .M_WriteStrobe(microblaze_0_dlmb_WRITESTROBE),
        .SYS_Rst(SYS_Rst_1),
        .Sl_CE(microblaze_0_dlmb_bus_CE),
        .Sl_DBus(microblaze_0_dlmb_bus_READDBUS),
        .Sl_Ready(microblaze_0_dlmb_bus_READY),
        .Sl_UE(microblaze_0_dlmb_bus_UE),
        .Sl_Wait(microblaze_0_dlmb_bus_WAIT));
  design_1_ilmb_bram_if_cntlr_0 ilmb_bram_if_cntlr
       (.BRAM_Addr_A(microblaze_0_ilmb_cntlr_ADDR),
        .BRAM_Clk_A(microblaze_0_ilmb_cntlr_CLK),
        .BRAM_Din_A({microblaze_0_ilmb_cntlr_DOUT[31],microblaze_0_ilmb_cntlr_DOUT[30],microblaze_0_ilmb_cntlr_DOUT[29],microblaze_0_ilmb_cntlr_DOUT[28],microblaze_0_ilmb_cntlr_DOUT[27],microblaze_0_ilmb_cntlr_DOUT[26],microblaze_0_ilmb_cntlr_DOUT[25],microblaze_0_ilmb_cntlr_DOUT[24],microblaze_0_ilmb_cntlr_DOUT[23],microblaze_0_ilmb_cntlr_DOUT[22],microblaze_0_ilmb_cntlr_DOUT[21],microblaze_0_ilmb_cntlr_DOUT[20],microblaze_0_ilmb_cntlr_DOUT[19],microblaze_0_ilmb_cntlr_DOUT[18],microblaze_0_ilmb_cntlr_DOUT[17],microblaze_0_ilmb_cntlr_DOUT[16],microblaze_0_ilmb_cntlr_DOUT[15],microblaze_0_ilmb_cntlr_DOUT[14],microblaze_0_ilmb_cntlr_DOUT[13],microblaze_0_ilmb_cntlr_DOUT[12],microblaze_0_ilmb_cntlr_DOUT[11],microblaze_0_ilmb_cntlr_DOUT[10],microblaze_0_ilmb_cntlr_DOUT[9],microblaze_0_ilmb_cntlr_DOUT[8],microblaze_0_ilmb_cntlr_DOUT[7],microblaze_0_ilmb_cntlr_DOUT[6],microblaze_0_ilmb_cntlr_DOUT[5],microblaze_0_ilmb_cntlr_DOUT[4],microblaze_0_ilmb_cntlr_DOUT[3],microblaze_0_ilmb_cntlr_DOUT[2],microblaze_0_ilmb_cntlr_DOUT[1],microblaze_0_ilmb_cntlr_DOUT[0]}),
        .BRAM_Dout_A(microblaze_0_ilmb_cntlr_DIN),
        .BRAM_EN_A(microblaze_0_ilmb_cntlr_EN),
        .BRAM_Rst_A(microblaze_0_ilmb_cntlr_RST),
        .BRAM_WEN_A(microblaze_0_ilmb_cntlr_WE),
        .LMB_ABus(microblaze_0_ilmb_bus_ABUS),
        .LMB_AddrStrobe(microblaze_0_ilmb_bus_ADDRSTROBE),
        .LMB_BE(microblaze_0_ilmb_bus_BE),
        .LMB_Clk(microblaze_0_Clk),
        .LMB_ReadStrobe(microblaze_0_ilmb_bus_READSTROBE),
        .LMB_Rst(SYS_Rst_1),
        .LMB_WriteDBus(microblaze_0_ilmb_bus_WRITEDBUS),
        .LMB_WriteStrobe(microblaze_0_ilmb_bus_WRITESTROBE),
        .Sl_CE(microblaze_0_ilmb_bus_CE),
        .Sl_DBus(microblaze_0_ilmb_bus_READDBUS),
        .Sl_Ready(microblaze_0_ilmb_bus_READY),
        .Sl_UE(microblaze_0_ilmb_bus_UE),
        .Sl_Wait(microblaze_0_ilmb_bus_WAIT));
  design_1_ilmb_v10_0 ilmb_v10
       (.LMB_ABus(microblaze_0_ilmb_bus_ABUS),
        .LMB_AddrStrobe(microblaze_0_ilmb_bus_ADDRSTROBE),
        .LMB_BE(microblaze_0_ilmb_bus_BE),
        .LMB_CE(microblaze_0_ilmb_CE),
        .LMB_Clk(microblaze_0_Clk),
        .LMB_ReadDBus(microblaze_0_ilmb_READDBUS),
        .LMB_ReadStrobe(microblaze_0_ilmb_bus_READSTROBE),
        .LMB_Ready(microblaze_0_ilmb_READY),
        .LMB_UE(microblaze_0_ilmb_UE),
        .LMB_Wait(microblaze_0_ilmb_WAIT),
        .LMB_WriteDBus(microblaze_0_ilmb_bus_WRITEDBUS),
        .LMB_WriteStrobe(microblaze_0_ilmb_bus_WRITESTROBE),
        .M_ABus(microblaze_0_ilmb_ABUS),
        .M_AddrStrobe(microblaze_0_ilmb_ADDRSTROBE),
        .M_BE({1'b0,1'b0,1'b0,1'b0}),
        .M_DBus({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .M_ReadStrobe(microblaze_0_ilmb_READSTROBE),
        .M_WriteStrobe(1'b0),
        .SYS_Rst(SYS_Rst_1),
        .Sl_CE(microblaze_0_ilmb_bus_CE),
        .Sl_DBus(microblaze_0_ilmb_bus_READDBUS),
        .Sl_Ready(microblaze_0_ilmb_bus_READY),
        .Sl_UE(microblaze_0_ilmb_bus_UE),
        .Sl_Wait(microblaze_0_ilmb_bus_WAIT));
  design_1_lmb_bram_0 lmb_bram
       (.addra({microblaze_0_dlmb_cntlr_ADDR[0],microblaze_0_dlmb_cntlr_ADDR[1],microblaze_0_dlmb_cntlr_ADDR[2],microblaze_0_dlmb_cntlr_ADDR[3],microblaze_0_dlmb_cntlr_ADDR[4],microblaze_0_dlmb_cntlr_ADDR[5],microblaze_0_dlmb_cntlr_ADDR[6],microblaze_0_dlmb_cntlr_ADDR[7],microblaze_0_dlmb_cntlr_ADDR[8],microblaze_0_dlmb_cntlr_ADDR[9],microblaze_0_dlmb_cntlr_ADDR[10],microblaze_0_dlmb_cntlr_ADDR[11],microblaze_0_dlmb_cntlr_ADDR[12],microblaze_0_dlmb_cntlr_ADDR[13],microblaze_0_dlmb_cntlr_ADDR[14],microblaze_0_dlmb_cntlr_ADDR[15],microblaze_0_dlmb_cntlr_ADDR[16],microblaze_0_dlmb_cntlr_ADDR[17],microblaze_0_dlmb_cntlr_ADDR[18],microblaze_0_dlmb_cntlr_ADDR[19],microblaze_0_dlmb_cntlr_ADDR[20],microblaze_0_dlmb_cntlr_ADDR[21],microblaze_0_dlmb_cntlr_ADDR[22],microblaze_0_dlmb_cntlr_ADDR[23],microblaze_0_dlmb_cntlr_ADDR[24],microblaze_0_dlmb_cntlr_ADDR[25],microblaze_0_dlmb_cntlr_ADDR[26],microblaze_0_dlmb_cntlr_ADDR[27],microblaze_0_dlmb_cntlr_ADDR[28],microblaze_0_dlmb_cntlr_ADDR[29],microblaze_0_dlmb_cntlr_ADDR[30],microblaze_0_dlmb_cntlr_ADDR[31]}),
        .addrb({microblaze_0_ilmb_cntlr_ADDR[0],microblaze_0_ilmb_cntlr_ADDR[1],microblaze_0_ilmb_cntlr_ADDR[2],microblaze_0_ilmb_cntlr_ADDR[3],microblaze_0_ilmb_cntlr_ADDR[4],microblaze_0_ilmb_cntlr_ADDR[5],microblaze_0_ilmb_cntlr_ADDR[6],microblaze_0_ilmb_cntlr_ADDR[7],microblaze_0_ilmb_cntlr_ADDR[8],microblaze_0_ilmb_cntlr_ADDR[9],microblaze_0_ilmb_cntlr_ADDR[10],microblaze_0_ilmb_cntlr_ADDR[11],microblaze_0_ilmb_cntlr_ADDR[12],microblaze_0_ilmb_cntlr_ADDR[13],microblaze_0_ilmb_cntlr_ADDR[14],microblaze_0_ilmb_cntlr_ADDR[15],microblaze_0_ilmb_cntlr_ADDR[16],microblaze_0_ilmb_cntlr_ADDR[17],microblaze_0_ilmb_cntlr_ADDR[18],microblaze_0_ilmb_cntlr_ADDR[19],microblaze_0_ilmb_cntlr_ADDR[20],microblaze_0_ilmb_cntlr_ADDR[21],microblaze_0_ilmb_cntlr_ADDR[22],microblaze_0_ilmb_cntlr_ADDR[23],microblaze_0_ilmb_cntlr_ADDR[24],microblaze_0_ilmb_cntlr_ADDR[25],microblaze_0_ilmb_cntlr_ADDR[26],microblaze_0_ilmb_cntlr_ADDR[27],microblaze_0_ilmb_cntlr_ADDR[28],microblaze_0_ilmb_cntlr_ADDR[29],microblaze_0_ilmb_cntlr_ADDR[30],microblaze_0_ilmb_cntlr_ADDR[31]}),
        .clka(microblaze_0_dlmb_cntlr_CLK),
        .clkb(microblaze_0_ilmb_cntlr_CLK),
        .dina({microblaze_0_dlmb_cntlr_DIN[0],microblaze_0_dlmb_cntlr_DIN[1],microblaze_0_dlmb_cntlr_DIN[2],microblaze_0_dlmb_cntlr_DIN[3],microblaze_0_dlmb_cntlr_DIN[4],microblaze_0_dlmb_cntlr_DIN[5],microblaze_0_dlmb_cntlr_DIN[6],microblaze_0_dlmb_cntlr_DIN[7],microblaze_0_dlmb_cntlr_DIN[8],microblaze_0_dlmb_cntlr_DIN[9],microblaze_0_dlmb_cntlr_DIN[10],microblaze_0_dlmb_cntlr_DIN[11],microblaze_0_dlmb_cntlr_DIN[12],microblaze_0_dlmb_cntlr_DIN[13],microblaze_0_dlmb_cntlr_DIN[14],microblaze_0_dlmb_cntlr_DIN[15],microblaze_0_dlmb_cntlr_DIN[16],microblaze_0_dlmb_cntlr_DIN[17],microblaze_0_dlmb_cntlr_DIN[18],microblaze_0_dlmb_cntlr_DIN[19],microblaze_0_dlmb_cntlr_DIN[20],microblaze_0_dlmb_cntlr_DIN[21],microblaze_0_dlmb_cntlr_DIN[22],microblaze_0_dlmb_cntlr_DIN[23],microblaze_0_dlmb_cntlr_DIN[24],microblaze_0_dlmb_cntlr_DIN[25],microblaze_0_dlmb_cntlr_DIN[26],microblaze_0_dlmb_cntlr_DIN[27],microblaze_0_dlmb_cntlr_DIN[28],microblaze_0_dlmb_cntlr_DIN[29],microblaze_0_dlmb_cntlr_DIN[30],microblaze_0_dlmb_cntlr_DIN[31]}),
        .dinb({microblaze_0_ilmb_cntlr_DIN[0],microblaze_0_ilmb_cntlr_DIN[1],microblaze_0_ilmb_cntlr_DIN[2],microblaze_0_ilmb_cntlr_DIN[3],microblaze_0_ilmb_cntlr_DIN[4],microblaze_0_ilmb_cntlr_DIN[5],microblaze_0_ilmb_cntlr_DIN[6],microblaze_0_ilmb_cntlr_DIN[7],microblaze_0_ilmb_cntlr_DIN[8],microblaze_0_ilmb_cntlr_DIN[9],microblaze_0_ilmb_cntlr_DIN[10],microblaze_0_ilmb_cntlr_DIN[11],microblaze_0_ilmb_cntlr_DIN[12],microblaze_0_ilmb_cntlr_DIN[13],microblaze_0_ilmb_cntlr_DIN[14],microblaze_0_ilmb_cntlr_DIN[15],microblaze_0_ilmb_cntlr_DIN[16],microblaze_0_ilmb_cntlr_DIN[17],microblaze_0_ilmb_cntlr_DIN[18],microblaze_0_ilmb_cntlr_DIN[19],microblaze_0_ilmb_cntlr_DIN[20],microblaze_0_ilmb_cntlr_DIN[21],microblaze_0_ilmb_cntlr_DIN[22],microblaze_0_ilmb_cntlr_DIN[23],microblaze_0_ilmb_cntlr_DIN[24],microblaze_0_ilmb_cntlr_DIN[25],microblaze_0_ilmb_cntlr_DIN[26],microblaze_0_ilmb_cntlr_DIN[27],microblaze_0_ilmb_cntlr_DIN[28],microblaze_0_ilmb_cntlr_DIN[29],microblaze_0_ilmb_cntlr_DIN[30],microblaze_0_ilmb_cntlr_DIN[31]}),
        .douta(microblaze_0_dlmb_cntlr_DOUT),
        .doutb(microblaze_0_ilmb_cntlr_DOUT),
        .ena(microblaze_0_dlmb_cntlr_EN),
        .enb(microblaze_0_ilmb_cntlr_EN),
        .rsta(microblaze_0_dlmb_cntlr_RST),
        .rstb(microblaze_0_ilmb_cntlr_RST),
        .wea({microblaze_0_dlmb_cntlr_WE[0],microblaze_0_dlmb_cntlr_WE[1],microblaze_0_dlmb_cntlr_WE[2],microblaze_0_dlmb_cntlr_WE[3]}),
        .web({microblaze_0_ilmb_cntlr_WE[0],microblaze_0_ilmb_cntlr_WE[1],microblaze_0_ilmb_cntlr_WE[2],microblaze_0_ilmb_cntlr_WE[3]}));
endmodule
