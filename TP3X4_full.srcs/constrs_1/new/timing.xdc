create_clock -period 3.125 -name DATA_CLK_0 -waveform {0.000 1.563} [get_ports ASIC0_Clk_p]
create_clock -period 3.125 -name DATA_CLK_1 -waveform {0.000 1.563} [get_ports ASIC1_Clk_p]
create_clock -period 3.125 -name DATA_CLK_2 -waveform {0.000 1.563} [get_ports ASIC2_Clk_p]
create_clock -period 3.125 -name DATA_CLK_3 -waveform {0.000 1.563} [get_ports ASIC3_Clk_p]

#From the 100MHz AXI clock to each of the data receive clocks
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]

#From the 156MHz AXIS clock to each of the data receive clocks
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]]

#From the 100MHz AXI to the 156MHz AXIS, and back
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]]

#From each of the data receive clocks to the AXI (100MHz) and AXIS (156MHz) clocks
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_0/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_1/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_2/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT0]]
set_false_path -from [get_clocks -of_objects [get_pins design_1_i/TP3X4_datarx_3/inst/tp3_data_rx_v1_0_S00_AXI_inst/DATARX/DATA_RX_CLK/inst/mmcme3_adv_inst/CLKOUT1]] -to [get_clocks -of_objects [get_pins design_1_i/clk_wiz_1/inst/mmcme3_adv_inst/CLKOUT1]]

