################################################################################

# This XDC is used only for OOC mode of synthesis, implementation
# This constraints file contains default clock frequencies to be used during
# out-of-context flows such as OOC Synthesis and Hierarchical Designs.
# This constraints file is not used in normal top-down synthesis (default flow
# of Vivado)
################################################################################
create_clock -name ASIC0_Data_p -period 10 [get_ports ASIC0_Data_p]
create_clock -name ASIC0_Data_n -period 10 [get_ports ASIC0_Data_n]
create_clock -name ASIC1_Data_n -period 10 [get_ports ASIC1_Data_n]
create_clock -name ASIC1_Data_p -period 10 [get_ports ASIC1_Data_p]
create_clock -name ASIC2_Data_n -period 10 [get_ports ASIC2_Data_n]
create_clock -name ASIC2_Data_p -period 10 [get_ports ASIC2_Data_p]
create_clock -name ASIC3_Data_n -period 10 [get_ports ASIC3_Data_n]
create_clock -name ASIC3_Data_p -period 10 [get_ports ASIC3_Data_p]
create_clock -name default_sysclk_300_clk_p -period 3.333 [get_ports default_sysclk_300_clk_p]
create_clock -name user_prog_clock_clk_p -period 6.400 [get_ports user_prog_clock_clk_p]

################################################################################