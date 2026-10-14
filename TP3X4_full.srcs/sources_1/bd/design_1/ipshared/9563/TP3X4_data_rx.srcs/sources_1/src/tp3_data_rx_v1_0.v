
`timescale 1 ns / 1 ps

	module tp3_data_rx_v1_0 #
	(
		// Users to add parameters here
		parameter unique_ID = 0,
		parameter use_fake_data = "true",
		parameter COMPILE_FOR_SIM = 0,
		parameter FAMILY = "KCU",

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface S00_AXI
		parameter integer C_S00_AXI_DATA_WIDTH	= 32,
		parameter integer C_S00_AXI_ADDR_WIDTH	= 6
	)
	(
		// Users to add ports here
        input data_clk,
        input global_timer_reset, //async
        input trigger,  
        input timetag,
        input shutter,  //sync to rd_clk
        input [7:0] ser_data,
        input [7:0] pairmask,
        input inhibit_pseudo_resp,
        output [7:0] testpoints,
        output MMCM_locked,
        output test,
        output hold_ET,
        input [41:0] high_res_ET,
        input [7:0] max_UDP_pkt_time,

		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface S00_AXI
		input wire  s00_axi_aclk,
		input wire  s00_axi_aresetn,
		input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr,
		input wire [2 : 0] s00_axi_awprot,
		input wire  s00_axi_awvalid,
		output wire  s00_axi_awready,
		input wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata,
		input wire [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb,
		input wire  s00_axi_wvalid,
		output wire  s00_axi_wready,
		output wire [1 : 0] s00_axi_bresp,
		output wire  s00_axi_bvalid,
		input wire  s00_axi_bready,
		input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr,
		input wire [2 : 0] s00_axi_arprot,
		input wire  s00_axi_arvalid,
		output wire  s00_axi_arready,
		output wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata,
		output wire [1 : 0] s00_axi_rresp,
		output wire  s00_axi_rvalid,
		input wire  s00_axi_rready,
		input wire  axis_clk,
		output wire [63:0] axis_tdata,  //[63:0]
        output wire axis_tvalid,
        output wire axis_tlast,
        input wire axis_tready
	);
// Instantiation of Axi Bus Interface S00_AXI
	tp3_data_rx_v1_0_S00_AXI # ( 
		.C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH),
		.unique_ID(unique_ID),
		.use_fake_data(use_fake_data),
		.COMPILE_FOR_SIM(COMPILE_FOR_SIM),
		.FAMILY(FAMILY)
	) tp3_data_rx_v1_0_S00_AXI_inst (
		.S_AXI_ACLK(s00_axi_aclk),
		.S_AXI_ARESETN(s00_axi_aresetn),
		.S_AXI_AWADDR(s00_axi_awaddr),
		.S_AXI_AWPROT(s00_axi_awprot),
		.S_AXI_AWVALID(s00_axi_awvalid),
		.S_AXI_AWREADY(s00_axi_awready),
		.S_AXI_WDATA(s00_axi_wdata),
		.S_AXI_WSTRB(s00_axi_wstrb),
		.S_AXI_WVALID(s00_axi_wvalid),
		.S_AXI_WREADY(s00_axi_wready),
		.S_AXI_BRESP(s00_axi_bresp),
		.S_AXI_BVALID(s00_axi_bvalid),
		.S_AXI_BREADY(s00_axi_bready),
		.S_AXI_ARADDR(s00_axi_araddr),
		.S_AXI_ARPROT(s00_axi_arprot),
		.S_AXI_ARVALID(s00_axi_arvalid),
		.S_AXI_ARREADY(s00_axi_arready),
		.S_AXI_RDATA(s00_axi_rdata),
		.S_AXI_RRESP(s00_axi_rresp),
		.S_AXI_RVALID(s00_axi_rvalid),
		.S_AXI_RREADY(s00_axi_rready),
		.data_clk(data_clk),
        .pairmask(pairmask),
        .ser_data(ser_data),
        .global_timer_reset(global_timer_reset), //async
        .high_res_ET(high_res_ET),
        .max_UDP_pkt_time(max_UDP_pkt_time),
        .hold_ET(hold_ET),
        .trigger(trigger),  
        .timetag(timetag),
        .shutter(shutter),  //sync to rd_clk
        .inhibit_pseudo_resp(inhibit_pseudo_resp),
        .MMCM_locked(MMCM_locked),
        .axis_clk(axis_clk),
        .axis_tdata(axis_tdata),  //[63:0]
        .axis_tvalid(axis_tvalid),
        .axis_tlast(axis_tlast),
        .axis_tready(axis_tready),
        .testpoints(testpoints),
        .interrupt(test)

	);

	// Add user logic here

	// User logic ends

	endmodule
