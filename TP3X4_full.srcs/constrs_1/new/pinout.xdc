set_property PACKAGE_PIN B10 [get_ports {spi_sclk_p[0]}]
set_property PACKAGE_PIN C19 [get_ports {ASIC3_Data_p[6]}]
set_property PACKAGE_PIN B24 [get_ports {ASIC0_Data_p[5]}]
set_property PACKAGE_PIN H21 [get_ports {ASIC0_Data_p[4]}]
set_property PACKAGE_PIN C21 [get_ports {ASIC0_Data_p[3]}]
set_property PACKAGE_PIN F23 [get_ports {ASIC0_Data_p[2]}]
set_property PACKAGE_PIN G22 [get_ports {ASIC0_Data_p[1]}]
set_property PACKAGE_PIN G24 [get_ports {ASIC0_Data_p[0]}]
set_property PACKAGE_PIN E10 [get_ports {ASIC1_Data_p[5]}]
set_property PACKAGE_PIN L12 [get_ports {ASIC1_Data_p[4]}]
set_property PACKAGE_PIN K11 [get_ports {ASIC1_Data_p[3]}]
set_property PACKAGE_PIN A13 [get_ports {ASIC1_Data_p[2]}]
set_property PACKAGE_PIN B9 [get_ports {ASIC1_Data_p[1]}]
set_property PACKAGE_PIN K10 [get_ports {ASIC1_Data_p[0]}]
set_property PACKAGE_PIN H19 [get_ports {ASIC2_Data_p[5]}]
set_property PACKAGE_PIN J19 [get_ports {ASIC2_Data_p[4]}]
set_property PACKAGE_PIN L19 [get_ports {ASIC2_Data_p[3]}]
set_property PACKAGE_PIN B14 [get_ports {ASIC2_Data_p[2]}]
set_property PACKAGE_PIN K18 [get_ports {ASIC2_Data_p[1]}]
set_property PACKAGE_PIN L15 [get_ports {ASIC2_Data_p[0]}]
set_property PACKAGE_PIN E15 [get_ports {ASIC3_Data_p[5]}]
set_property PACKAGE_PIN A19 [get_ports {ASIC3_Data_p[4]}]
set_property PACKAGE_PIN C18 [get_ports {ASIC3_Data_p[3]}]
set_property PACKAGE_PIN F15 [get_ports {ASIC3_Data_p[2]}]
set_property PACKAGE_PIN B15 [get_ports {ASIC3_Data_p[1]}]
set_property PACKAGE_PIN H17 [get_ports {ASIC3_Data_p[0]}]
set_property PACKAGE_PIN G20 [get_ports {ASIC0_Data_p[6]}]
set_property PACKAGE_PIN J8 [get_ports {ASIC1_Data_p[6]}]
set_property PACKAGE_PIN K16 [get_ports {ASIC2_Data_p[6]}]
set_property PACKAGE_PIN D19 [get_ports {ASIC3_Data_p[7]}]
set_property PACKAGE_PIN D24 [get_ports {ASIC0_Data_p[7]}]
set_property PACKAGE_PIN F8 [get_ports {ASIC1_Data_p[7]}]
set_property PACKAGE_PIN G19 [get_ports {ASIC2_Data_p[7]}]
set_property PACKAGE_PIN H27 [get_ports ext_trigger_in]

set_property PACKAGE_PIN G27 [get_ports timetag]

set_property PACKAGE_PIN F12 [get_ports {mgt_clk_sel[0]}]

set_property PACKAGE_PIN B25 [get_ports {serdata_p[0]}]
set_property PACKAGE_PIN D13 [get_ports {serdata_p[1]}]
set_property PACKAGE_PIN J9 [get_ports {serdata_p[2]}]
set_property PACKAGE_PIN D14 [get_ports {serdata_p[3]}]

set_property PACKAGE_PIN E20 [get_ports {enable_p[0]}]
set_property PACKAGE_PIN L13 [get_ports {enable_p[1]}]
set_property PACKAGE_PIN D8 [get_ports {enable_p[2]}]
set_property PACKAGE_PIN B17 [get_ports {enable_p[3]}]

set_property PACKAGE_PIN L8 [get_ports {serclk_p[0]}]

set_property PACKAGE_PIN C26 [get_ports {refclk_p[0]}]

set_property PACKAGE_PIN B20 [get_ports {shutter_p[0]}]


set_property PACKAGE_PIN E25 [get_ports spi_mosi]

set_property PACKAGE_PIN D25 [get_ports spi_miso]

set_property IOSTANDARD LVCMOS18 [get_ports {spi_sel[*]}]
set_property PACKAGE_PIN E16 [get_ports {spi_sel[0]}]
set_property PACKAGE_PIN D16 [get_ports {spi_sel[1]}]
set_property PACKAGE_PIN H12 [get_ports {spi_sel[2]}]

set_property PACKAGE_PIN H11 [get_ports {t0sync_p[0]}]

set_property PACKAGE_PIN G17 [get_ports {asic_rst_p[0]}]

set_property PACKAGE_PIN D20 [get_ports {epp_p[0]}]

set_property PACKAGE_PIN J15 [get_ports {ext_tp_p[0]}]

set_property PACKAGE_PIN P6 [get_ports user_prog_clock_clk_p]

set_property PACKAGE_PIN E22 [get_ports ASIC0_Clk_p]
set_property PACKAGE_PIN G9 [get_ports ASIC1_Clk_p]
set_property PACKAGE_PIN F18 [get_ports ASIC2_Clk_p]
set_property PACKAGE_PIN E18 [get_ports ASIC3_Clk_p]

set_property IOSTANDARD SLVS_400_18 [get_ports {ASIC0_Data_p[*]}]
set_property IOSTANDARD SLVS_400_18 [get_ports {ASIC1_Data_p[*]}]
set_property IOSTANDARD SLVS_400_18 [get_ports {ASIC2_Data_p[*]}]
set_property IOSTANDARD SLVS_400_18 [get_ports {ASIC3_Data_p[*]}]

set_property DIFF_TERM_ADV TERM_100 [get_ports {ASIC0_Data_p[*]}]
set_property DIFF_TERM_ADV TERM_100 [get_ports {ASIC1_Data_p[*]}]
set_property DIFF_TERM_ADV TERM_100 [get_ports {ASIC2_Data_p[*]}]
set_property DIFF_TERM_ADV TERM_100 [get_ports {ASIC3_Data_p[*]}]

set_property IOSTANDARD LVDS [get_ports {serdata_p[*]}]
set_property IOSTANDARD LVDS [get_ports {enable_p[*]}]

set_property PACKAGE_PIN G12 [get_ports {pwr_enable[0]}]

set_property DIFF_TERM_ADV TERM_100 [get_ports {pllmon_p[*]}]
set_property IOSTANDARD SLVS_400_18 [get_ports {pllmon_p[*]}]
set_property PACKAGE_PIN B21 [get_ports {pllmon_p[0]}]
set_property PACKAGE_PIN G15 [get_ports {pllmon_p[1]}]
set_property PACKAGE_PIN D9 [get_ports {pllmon_p[2]}]
set_property PACKAGE_PIN A27 [get_ports {pllmon_p[3]}]
set_property PACKAGE_PIN D23 [get_ports pllmon_out]
set_property PACKAGE_PIN C23 [get_ports {J35[0]}]

#These are on J53, but the level translator is not fast enough
#set_property IOSTANDARD LVCMOS12 [get_ports {testpoints[*]}]
#set_property PACKAGE_PIN AL14 [get_ports {testpoints[0]}]
#set_property PACKAGE_PIN AM14 [get_ports {testpoints[1]}]
#set_property PACKAGE_PIN AP16 [get_ports {testpoints[2]}]
#set_property PACKAGE_PIN AP15 [get_ports {testpoints[3]}]
#set_property PACKAGE_PIN AM16 [get_ports {testpoints[4]}]
#set_property PACKAGE_PIN AM15 [get_ports {testpoints[5]}]
#set_property PACKAGE_PIN AN18 [get_ports {testpoints[6]}]
#set_property PACKAGE_PIN AN17 [get_ports {testpoints[7]}]

#these are on the FMC LPC, J2
set_property IOSTANDARD LVCMOS18 [get_ports {testpoints[*]}]
#set_property PACKAGE_PIN W28 [get_ports {testpoints[0]}]
#set_property PACKAGE_PIN Y28 [get_ports {testpoints[1]}]
#set_property PACKAGE_PIN U24 [get_ports {testpoints[2]}]
#set_property PACKAGE_PIN U25 [get_ports {testpoints[3]}]
#set_property PACKAGE_PIN AC22 [get_ports {testpoints[4]}]
#set_property PACKAGE_PIN AC23 [get_ports {testpoints[5]}]
#set_property PACKAGE_PIN AB21 [get_ports {testpoints[6]}]
#set_property PACKAGE_PIN AC21 [get_ports {testpoints[7]}]
#These come out on the breakout board as DQ0 to DQ7
set_property PACKAGE_PIN AA24 [get_ports {testpoints[0]}]
set_property PACKAGE_PIN AA22 [get_ports {testpoints[1]}]
set_property PACKAGE_PIN AB22 [get_ports {testpoints[2]}]
set_property PACKAGE_PIN U26 [get_ports {testpoints[3]}]
set_property PACKAGE_PIN U27 [get_ports {testpoints[4]}]
set_property PACKAGE_PIN V22 [get_ports {testpoints[5]}]
set_property PACKAGE_PIN V23 [get_ports {testpoints[6]}]
set_property PACKAGE_PIN V21 [get_ports {testpoints[7]}]


set_property IOSTANDARD LVCMOS18 [get_ports ext_trigger_in]
set_property PULLDOWN true [get_ports ext_trigger_in]
set_property IOSTANDARD LVCMOS18 [get_ports timetag]
set_property PULLDOWN true [get_ports timetag]
set_property IOSTANDARD LVCMOS18 [get_ports {mgt_clk_sel[0]}]
set_property IOSTANDARD LVDS [get_ports {serclk_p[0]}]
set_property IOSTANDARD LVDS [get_ports {refclk_p[0]}]
set_property IOSTANDARD LVDS [get_ports {shutter_p[0]}]
set_property IOSTANDARD LVDS [get_ports {spi_sclk_p[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports spi_mosi]
set_property IOSTANDARD LVCMOS18 [get_ports spi_miso]
set_property IOSTANDARD LVDS [get_ports {t0sync_p[0]}]
set_property IOSTANDARD LVDS [get_ports {asic_rst_p[0]}]
set_property IOSTANDARD LVDS [get_ports {epp_p[0]}]
set_property IOSTANDARD LVDS [get_ports {ext_tp_p[0]}]
set_property IOSTANDARD SLVS_400_18 [get_ports ASIC0_Clk_p]
set_property IOSTANDARD SLVS_400_18 [get_ports ASIC1_Clk_p]
set_property IOSTANDARD SLVS_400_18 [get_ports ASIC2_Clk_p]
set_property IOSTANDARD SLVS_400_18 [get_ports ASIC3_Clk_p]
set_property DIFF_TERM_ADV TERM_100 [get_ports ASIC0_Clk_p]
set_property DIFF_TERM_ADV TERM_100 [get_ports ASIC1_Clk_p]
set_property DIFF_TERM_ADV TERM_100 [get_ports ASIC2_Clk_p]
set_property DIFF_TERM_ADV TERM_100 [get_ports ASIC3_Clk_p]
set_property IOSTANDARD LVCMOS18 [get_ports {pwr_enable[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports pllmon_out]
set_property IOSTANDARD LVCMOS18 [get_ports {J35[0]}]

####################################################################################
# Constraints from file : 'timing_ddr4_clk.xdc'
####################################################################################

