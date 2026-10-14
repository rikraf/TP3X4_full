

#From the 300MHz system clock (which generates the 100MHz AXI clock) to each of the data receive clocks

#From each of the data receive clocks to the 300MHz system clock (which generates the 100MHz AXI clk)

#From the 156MHz AXIS clock to each of the data receive clocks
#set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
#set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
#set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
#set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]




####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################

set_property CLOCK_DEDICATED_ROUTE BACKBONE [get_nets {design_1_i/bufg_0/U0/BUFG_O[0]}]


####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################



####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################



####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################




####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################




####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################



####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################



####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################



####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################



####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]

create_clock -period 3.125 -name DATA_CLK_0 -waveform {0.000 1.563} [get_ports ASIC0_Clk_p]
create_clock -period 3.125 -name DATA_CLK_1 -waveform {0.000 1.563} [get_ports ASIC1_Clk_p]
create_clock -period 3.125 -name DATA_CLK_2 -waveform {0.000 1.563} [get_ports ASIC2_Clk_p]
create_clock -period 3.125 -name DATA_CLK_3 -waveform {0.000 1.563} [get_ports ASIC3_Clk_p]
set_false_path -from [get_clocks default_sysclk_300_clk_p] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks default_sysclk_300_clk_p] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT2]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT3]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_rx_inst_0/gen_gtwiz_userclk_rx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT2]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT3]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_0/inst/mmcme3_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]
set_false_path -from [get_pins design_1_i/reset_sync_0/inst/S0/one_pipeline.sreg_pipe_reg/C] -to [get_pins {design_1_i/elapsed_time_0/inst/S_RESET/sreg_reg[0]/D}]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/ddr4_0/inst/u_ddr4_infrastructure/gen_mmcme3.u_mmcme_adv_inst/CLKOUT2]] -to [get_clocks -of_objects [get_pins design_1_i/xxv_ethernet_0/inst/i_core_gtwiz_userclk_tx_inst_0/gen_gtwiz_userclk_tx_main.bufg_gt_usrclk2_inst/O]]

####################################################################################
# Constraints from file : 'design_1_ddr4_0_0_board.xdc'
####################################################################################


set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk]
