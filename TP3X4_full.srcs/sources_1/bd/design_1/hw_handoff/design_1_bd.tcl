
################################################################
# This is a generated script based on design: design_1
#
# Though there are limitations about the generated script,
# the main purpose of this utility is to make learning
# IP Integrator Tcl commands easier.
################################################################

namespace eval _tcl {
proc get_script_folder {} {
   set script_path [file normalize [info script]]
   set script_folder [file dirname $script_path]
   return $script_folder
}
}
variable script_folder
set script_folder [_tcl::get_script_folder]

################################################################
# Check if script is running in correct Vivado version.
################################################################
set scripts_vivado_version 2020.2
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_gid_msg -ssname BD::TCL -id 2041 -severity "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# command_mux, eight_3_encode, elapsed_time, pll_mon_mux, reset_sync

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xcku040-ffva1156-2-e
   set_property BOARD_PART xilinx.com:kcu105:part0:1.7 [current_project]
}


# CHANGE DESIGN NAME HERE
variable design_name
set design_name design_1

# If you do not already have an existing IP Integrator design open,
# you can create a design using the following command:
#    create_bd_design $design_name

# Creating design if needed
set errMsg ""
set nRet 0

set cur_design [current_bd_design -quiet]
set list_cells [get_bd_cells -quiet]

if { ${design_name} eq "" } {
   # USE CASES:
   #    1) Design_name not set

   set errMsg "Please set the variable <design_name> to a non-empty value."
   set nRet 1

} elseif { ${cur_design} ne "" && ${list_cells} eq "" } {
   # USE CASES:
   #    2): Current design opened AND is empty AND names same.
   #    3): Current design opened AND is empty AND names diff; design_name NOT in project.
   #    4): Current design opened AND is empty AND names diff; design_name exists in project.

   if { $cur_design ne $design_name } {
      common::send_gid_msg -ssname BD::TCL -id 2001 -severity "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_gid_msg -ssname BD::TCL -id 2002 -severity "INFO" "Constructing design in IPI design <$cur_design>..."

} elseif { ${cur_design} ne "" && $list_cells ne "" && $cur_design eq $design_name } {
   # USE CASES:
   #    5) Current design opened AND has components AND same names.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 1
} elseif { [get_files -quiet ${design_name}.bd] ne "" } {
   # USE CASES: 
   #    6) Current opened design, has components, but diff names, design_name exists in project.
   #    7) No opened design, design_name exists in project.

   set errMsg "Design <$design_name> already exists in your project, please set the variable <design_name> to another value."
   set nRet 2

} else {
   # USE CASES:
   #    8) No opened design, design_name not in project.
   #    9) Current opened design, has components, but diff names, design_name not in project.

   common::send_gid_msg -ssname BD::TCL -id 2003 -severity "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_gid_msg -ssname BD::TCL -id 2004 -severity "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_gid_msg -ssname BD::TCL -id 2005 -severity "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_gid_msg -ssname BD::TCL -id 2006 -severity "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################


# Hierarchical cell: microblaze_0_local_memory
proc create_hier_cell_microblaze_0_local_memory { parentCell nameHier } {

  variable script_folder

  if { $parentCell eq "" || $nameHier eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2092 -severity "ERROR" "create_hier_cell_microblaze_0_local_memory() - Empty argument(s)!"}
     return
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj

  # Create cell and set as current instance
  set hier_obj [create_bd_cell -type hier $nameHier]
  current_bd_instance $hier_obj

  # Create interface pins
  create_bd_intf_pin -mode MirroredMaster -vlnv xilinx.com:interface:lmb_rtl:1.0 DLMB

  create_bd_intf_pin -mode MirroredMaster -vlnv xilinx.com:interface:lmb_rtl:1.0 ILMB


  # Create pins
  create_bd_pin -dir I -type clk LMB_Clk
  create_bd_pin -dir I -type rst SYS_Rst

  # Create instance: dlmb_bram_if_cntlr, and set properties
  set dlmb_bram_if_cntlr [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 dlmb_bram_if_cntlr ]
  set_property -dict [ list \
   CONFIG.C_ECC {0} \
 ] $dlmb_bram_if_cntlr

  # Create instance: dlmb_v10, and set properties
  set dlmb_v10 [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 dlmb_v10 ]

  # Create instance: ilmb_bram_if_cntlr, and set properties
  set ilmb_bram_if_cntlr [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_bram_if_cntlr:4.0 ilmb_bram_if_cntlr ]
  set_property -dict [ list \
   CONFIG.C_ECC {0} \
 ] $ilmb_bram_if_cntlr

  # Create instance: ilmb_v10, and set properties
  set ilmb_v10 [ create_bd_cell -type ip -vlnv xilinx.com:ip:lmb_v10:3.0 ilmb_v10 ]

  # Create instance: lmb_bram, and set properties
  set lmb_bram [ create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 lmb_bram ]
  set_property -dict [ list \
   CONFIG.Enable_B {Use_ENB_Pin} \
   CONFIG.Memory_Type {True_Dual_Port_RAM} \
   CONFIG.Port_B_Clock {100} \
   CONFIG.Port_B_Enable_Rate {100} \
   CONFIG.Port_B_Write_Rate {50} \
   CONFIG.Use_RSTB_Pin {true} \
   CONFIG.use_bram_block {BRAM_Controller} \
 ] $lmb_bram

  # Create interface connections
  connect_bd_intf_net -intf_net microblaze_0_dlmb [get_bd_intf_pins DLMB] [get_bd_intf_pins dlmb_v10/LMB_M]
  connect_bd_intf_net -intf_net microblaze_0_dlmb_bus [get_bd_intf_pins dlmb_bram_if_cntlr/SLMB] [get_bd_intf_pins dlmb_v10/LMB_Sl_0]
  connect_bd_intf_net -intf_net microblaze_0_dlmb_cntlr [get_bd_intf_pins dlmb_bram_if_cntlr/BRAM_PORT] [get_bd_intf_pins lmb_bram/BRAM_PORTA]
  connect_bd_intf_net -intf_net microblaze_0_ilmb [get_bd_intf_pins ILMB] [get_bd_intf_pins ilmb_v10/LMB_M]
  connect_bd_intf_net -intf_net microblaze_0_ilmb_bus [get_bd_intf_pins ilmb_bram_if_cntlr/SLMB] [get_bd_intf_pins ilmb_v10/LMB_Sl_0]
  connect_bd_intf_net -intf_net microblaze_0_ilmb_cntlr [get_bd_intf_pins ilmb_bram_if_cntlr/BRAM_PORT] [get_bd_intf_pins lmb_bram/BRAM_PORTB]

  # Create port connections
  connect_bd_net -net SYS_Rst_1 [get_bd_pins SYS_Rst] [get_bd_pins dlmb_bram_if_cntlr/LMB_Rst] [get_bd_pins dlmb_v10/SYS_Rst] [get_bd_pins ilmb_bram_if_cntlr/LMB_Rst] [get_bd_pins ilmb_v10/SYS_Rst]
  connect_bd_net -net microblaze_0_Clk [get_bd_pins LMB_Clk] [get_bd_pins dlmb_bram_if_cntlr/LMB_Clk] [get_bd_pins dlmb_v10/LMB_Clk] [get_bd_pins ilmb_bram_if_cntlr/LMB_Clk] [get_bd_pins ilmb_v10/LMB_Clk]

  # Restore current instance
  current_bd_instance $oldCurInst
}


# Procedure to create entire design; Provide argument to make
# procedure reusable. If parentCell is "", will use root.
proc create_root_design { parentCell } {

  variable script_folder
  variable design_name

  if { $parentCell eq "" } {
     set parentCell [get_bd_cells /]
  }

  # Get object for parentCell
  set parentObj [get_bd_cells $parentCell]
  if { $parentObj == "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2090 -severity "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2091 -severity "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports
  set ddr4_sdram [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:ddr4_rtl:1.0 ddr4_sdram ]

  set default_sysclk_300 [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 default_sysclk_300 ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {300000000} \
   ] $default_sysclk_300

  set gt_rtl [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:gt_rtl:1.0 gt_rtl ]

  set rs232_uart [ create_bd_intf_port -mode Master -vlnv xilinx.com:interface:uart_rtl:1.0 rs232_uart ]

  set user_prog_clock [ create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 user_prog_clock ]
  set_property -dict [ list \
   CONFIG.FREQ_HZ {156250000} \
   ] $user_prog_clock


  # Create ports
  set ASIC0_Clk_n [ create_bd_port -dir I ASIC0_Clk_n ]
  set ASIC0_Clk_p [ create_bd_port -dir I ASIC0_Clk_p ]
  set ASIC0_Data_n [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC0_Data_n ]
  set ASIC0_Data_p [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC0_Data_p ]
  set ASIC1_Clk_n [ create_bd_port -dir I ASIC1_Clk_n ]
  set ASIC1_Clk_p [ create_bd_port -dir I ASIC1_Clk_p ]
  set ASIC1_Data_n [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC1_Data_n ]
  set ASIC1_Data_p [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC1_Data_p ]
  set ASIC2_Clk_n [ create_bd_port -dir I ASIC2_Clk_n ]
  set ASIC2_Clk_p [ create_bd_port -dir I ASIC2_Clk_p ]
  set ASIC2_Data_n [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC2_Data_n ]
  set ASIC2_Data_p [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC2_Data_p ]
  set ASIC3_Clk_n [ create_bd_port -dir I ASIC3_Clk_n ]
  set ASIC3_Clk_p [ create_bd_port -dir I ASIC3_Clk_p ]
  set ASIC3_Data_n [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC3_Data_n ]
  set ASIC3_Data_p [ create_bd_port -dir I -from 7 -to 0 -type clk ASIC3_Data_p ]
  set J35 [ create_bd_port -dir O -from 0 -to 0 J35 ]
  set asic_rst_n [ create_bd_port -dir O -from 0 -to 0 -type clk asic_rst_n ]
  set asic_rst_p [ create_bd_port -dir O -from 0 -to 0 -type clk asic_rst_p ]
  set enable_n [ create_bd_port -dir O -from 3 -to 0 enable_n ]
  set enable_p [ create_bd_port -dir O -from 3 -to 0 enable_p ]
  set epp_n [ create_bd_port -dir O -from 0 -to 0 -type clk epp_n ]
  set epp_p [ create_bd_port -dir O -from 0 -to 0 -type clk epp_p ]
  set ext_tp_n [ create_bd_port -dir O -from 0 -to 0 -type clk ext_tp_n ]
  set ext_tp_p [ create_bd_port -dir O -from 0 -to 0 -type clk ext_tp_p ]
  set ext_trigger_in [ create_bd_port -dir I ext_trigger_in ]
  set mgt_clk_sel [ create_bd_port -dir O -from 0 -to 0 mgt_clk_sel ]
  set pllmon_n [ create_bd_port -dir I -from 3 -to 0 pllmon_n ]
  set pllmon_out [ create_bd_port -dir O pllmon_out ]
  set pllmon_p [ create_bd_port -dir I -from 3 -to 0 pllmon_p ]
  set pwr_enable [ create_bd_port -dir O -from 0 -to 0 pwr_enable ]
  set refclk_n [ create_bd_port -dir O -from 0 -to 0 refclk_n ]
  set refclk_p [ create_bd_port -dir O -from 0 -to 0 refclk_p ]
  set reset [ create_bd_port -dir I -type rst reset ]
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_HIGH} \
 ] $reset
  set serclk_n [ create_bd_port -dir O -from 0 -to 0 serclk_n ]
  set serclk_p [ create_bd_port -dir O -from 0 -to 0 serclk_p ]
  set serdata_n [ create_bd_port -dir O -from 3 -to 0 serdata_n ]
  set serdata_p [ create_bd_port -dir O -from 3 -to 0 serdata_p ]
  set shutter_n [ create_bd_port -dir O -from 0 -to 0 shutter_n ]
  set shutter_p [ create_bd_port -dir O -from 0 -to 0 shutter_p ]
  set spi_miso [ create_bd_port -dir I spi_miso ]
  set spi_mosi [ create_bd_port -dir O spi_mosi ]
  set spi_sclk_n [ create_bd_port -dir O -from 0 -to 0 -type clk spi_sclk_n ]
  set spi_sclk_p [ create_bd_port -dir O -from 0 -to 0 -type clk spi_sclk_p ]
  set spi_sel [ create_bd_port -dir O -from 2 -to 0 spi_sel ]
  set t0sync_n [ create_bd_port -dir O -from 0 -to 0 -type clk t0sync_n ]
  set t0sync_p [ create_bd_port -dir O -from 0 -to 0 -type clk t0sync_p ]
  set testpoints [ create_bd_port -dir O -from 7 -to 0 testpoints ]
  set timetag [ create_bd_port -dir I timetag ]

  # Create instance: TP3X4_datarx_0, and set properties
  set TP3X4_datarx_0 [ create_bd_cell -type ip -vlnv techne.com:user:TP3X4_datarx:1.1 TP3X4_datarx_0 ]
  set_property -dict [ list \
   CONFIG.unique_ID {0} \
   CONFIG.use_fake_data {TRUE} \
 ] $TP3X4_datarx_0

  # Create instance: TP3X4_datarx_1, and set properties
  set TP3X4_datarx_1 [ create_bd_cell -type ip -vlnv techne.com:user:TP3X4_datarx:1.1 TP3X4_datarx_1 ]
  set_property -dict [ list \
   CONFIG.unique_ID {1} \
   CONFIG.use_fake_data {TRUE} \
 ] $TP3X4_datarx_1

  # Create instance: TP3X4_datarx_2, and set properties
  set TP3X4_datarx_2 [ create_bd_cell -type ip -vlnv techne.com:user:TP3X4_datarx:1.1 TP3X4_datarx_2 ]
  set_property -dict [ list \
   CONFIG.unique_ID {2} \
   CONFIG.use_fake_data {TRUE} \
 ] $TP3X4_datarx_2

  # Create instance: TP3X4_datarx_3, and set properties
  set TP3X4_datarx_3 [ create_bd_cell -type ip -vlnv techne.com:user:TP3X4_datarx:1.1 TP3X4_datarx_3 ]
  set_property -dict [ list \
   CONFIG.unique_ID {3} \
   CONFIG.use_fake_data {TRUE} \
 ] $TP3X4_datarx_3

  # Create instance: axi_fifo_mm_s_1, and set properties
  set axi_fifo_mm_s_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_fifo_mm_s:4.2 axi_fifo_mm_s_1 ]
  set_property -dict [ list \
   CONFIG.C_AXIS_TUSER_WIDTH {4} \
   CONFIG.C_DATA_INTERFACE_TYPE {0} \
   CONFIG.C_HAS_AXIS_TKEEP {true} \
   CONFIG.C_RX_FIFO_DEPTH {65536} \
   CONFIG.C_RX_FIFO_PE_THRESHOLD {5} \
   CONFIG.C_RX_FIFO_PF_THRESHOLD {65531} \
   CONFIG.C_S_AXI4_DATA_WIDTH {32} \
   CONFIG.C_TX_FIFO_DEPTH {1024} \
   CONFIG.C_TX_FIFO_PE_THRESHOLD {5} \
   CONFIG.C_TX_FIFO_PF_THRESHOLD {1019} \
   CONFIG.C_USE_TX_CTRL {0} \
 ] $axi_fifo_mm_s_1

  # Create instance: axi_gpio_0, and set properties
  set axi_gpio_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 axi_gpio_0 ]
  set_property -dict [ list \
   CONFIG.C_ALL_OUTPUTS_2 {1} \
   CONFIG.C_IS_DUAL {1} \
 ] $axi_gpio_0

  # Create instance: axi_intc_0, and set properties
  set axi_intc_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_intc:4.1 axi_intc_0 ]
  set_property -dict [ list \
   CONFIG.C_KIND_OF_EDGE {0xFFFFFFFE} \
   CONFIG.C_KIND_OF_INTR {0xFFFFFFFD} \
 ] $axi_intc_0

  # Create instance: axi_quad_spi_0, and set properties
  set axi_quad_spi_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_quad_spi:3.2 axi_quad_spi_0 ]
  set_property -dict [ list \
   CONFIG.C_NUM_SS_BITS {8} \
   CONFIG.Multiples16 {8} \
 ] $axi_quad_spi_0

  # Create instance: axi_smc, and set properties
  set axi_smc [ create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 axi_smc ]
  set_property -dict [ list \
   CONFIG.NUM_CLKS {2} \
   CONFIG.NUM_MI {15} \
   CONFIG.NUM_SI {3} \
 ] $axi_smc

  # Create instance: axi_timer_0, and set properties
  set axi_timer_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_timer:2.0 axi_timer_0 ]
  set_property -dict [ list \
   CONFIG.enable_timer2 {0} \
 ] $axi_timer_0

  # Create instance: axi_uartlite_0, and set properties
  set axi_uartlite_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axi_uartlite:2.0 axi_uartlite_0 ]
  set_property -dict [ list \
   CONFIG.C_BAUDRATE {115200} \
   CONFIG.UARTLITE_BOARD_INTERFACE {rs232_uart} \
   CONFIG.USE_BOARD_FLOW {true} \
 ] $axi_uartlite_0

  # Create instance: axis_dwidth_converter_0, and set properties
  set axis_dwidth_converter_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter_0 ]
  set_property -dict [ list \
   CONFIG.HAS_MI_TKEEP {1} \
   CONFIG.HAS_TKEEP {1} \
   CONFIG.HAS_TLAST {1} \
   CONFIG.M_TDATA_NUM_BYTES {8} \
   CONFIG.S_TDATA_NUM_BYTES {4} \
 ] $axis_dwidth_converter_0

  # Create instance: axis_dwidth_converter_1, and set properties
  set axis_dwidth_converter_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 axis_dwidth_converter_1 ]
  set_property -dict [ list \
   CONFIG.HAS_TKEEP {1} \
   CONFIG.HAS_TLAST {1} \
   CONFIG.M_TDATA_NUM_BYTES {4} \
   CONFIG.S_TDATA_NUM_BYTES {8} \
 ] $axis_dwidth_converter_1

  # Create instance: axis_switch_0, and set properties
  set axis_switch_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:axis_switch:1.1 axis_switch_0 ]
  set_property -dict [ list \
   CONFIG.ARB_ALGORITHM {3} \
   CONFIG.ARB_ON_MAX_XFERS {0} \
   CONFIG.ARB_ON_NUM_CYCLES {0} \
   CONFIG.ARB_ON_TLAST {1} \
   CONFIG.NUM_SI {5} \
 ] $axis_switch_0

  # Create instance: bufg_0, and set properties
  set bufg_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 bufg_0 ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {BUFG} \
 ] $bufg_0

  # Create instance: cc_fifo_2, and set properties
  set cc_fifo_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 cc_fifo_2 ]
  set_property -dict [ list \
   CONFIG.Clock_Type_AXI {Independent_Clock} \
   CONFIG.Empty_Threshold_Assert_Value_axis {506} \
   CONFIG.Empty_Threshold_Assert_Value_rach {13} \
   CONFIG.Empty_Threshold_Assert_Value_rdch {1018} \
   CONFIG.Empty_Threshold_Assert_Value_wach {13} \
   CONFIG.Empty_Threshold_Assert_Value_wdch {1018} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {13} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Implementation_axis {Independent_Clocks_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_rach {Independent_Clocks_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Independent_Clocks_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Independent_Clocks_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Independent_Clocks_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Independent_Clocks_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {511} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {512} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
 ] $cc_fifo_2

  # Create instance: cc_fifo_3, and set properties
  set cc_fifo_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 cc_fifo_3 ]
  set_property -dict [ list \
   CONFIG.Clock_Type_AXI {Independent_Clock} \
   CONFIG.Empty_Threshold_Assert_Value_axis {506} \
   CONFIG.Empty_Threshold_Assert_Value_rach {13} \
   CONFIG.Empty_Threshold_Assert_Value_rdch {1018} \
   CONFIG.Empty_Threshold_Assert_Value_wach {13} \
   CONFIG.Empty_Threshold_Assert_Value_wdch {1018} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {13} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Implementation_axis {Independent_Clocks_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_rach {Independent_Clocks_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Independent_Clocks_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Independent_Clocks_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Independent_Clocks_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Independent_Clocks_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {511} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {512} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
 ] $cc_fifo_3

  # Create instance: clk_wiz_0, and set properties
  set clk_wiz_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 clk_wiz_0 ]
  set_property -dict [ list \
   CONFIG.CLKOUT1_JITTER {110.209} \
   CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {250.000} \
   CONFIG.CLKOUT2_JITTER {110.209} \
   CONFIG.CLKOUT2_PHASE_ERROR {98.575} \
   CONFIG.CLKOUT2_REQUESTED_OUT_FREQ {250.000} \
   CONFIG.CLKOUT2_REQUESTED_PHASE {90} \
   CONFIG.CLKOUT2_USED {true} \
   CONFIG.CLKOUT3_JITTER {110.209} \
   CONFIG.CLKOUT3_PHASE_ERROR {98.575} \
   CONFIG.CLKOUT3_REQUESTED_OUT_FREQ {250.000} \
   CONFIG.CLKOUT3_REQUESTED_PHASE {180} \
   CONFIG.CLKOUT3_USED {true} \
   CONFIG.CLKOUT4_JITTER {110.209} \
   CONFIG.CLKOUT4_PHASE_ERROR {98.575} \
   CONFIG.CLKOUT4_REQUESTED_OUT_FREQ {250.000} \
   CONFIG.CLKOUT4_REQUESTED_PHASE {270} \
   CONFIG.CLKOUT4_USED {true} \
   CONFIG.MMCM_CLKOUT0_DIVIDE_F {4.000} \
   CONFIG.MMCM_CLKOUT1_DIVIDE {4} \
   CONFIG.MMCM_CLKOUT1_PHASE {90.000} \
   CONFIG.MMCM_CLKOUT2_DIVIDE {4} \
   CONFIG.MMCM_CLKOUT2_PHASE {180.000} \
   CONFIG.MMCM_CLKOUT3_DIVIDE {4} \
   CONFIG.MMCM_CLKOUT3_PHASE {270.000} \
   CONFIG.NUM_OUT_CLKS {4} \
   CONFIG.PRIM_SOURCE {No_buffer} \
   CONFIG.RESET_PORT {resetn} \
   CONFIG.RESET_TYPE {ACTIVE_LOW} \
   CONFIG.USE_LOCKED {false} \
   CONFIG.USE_RESET {true} \
 ] $clk_wiz_0

  # Create instance: command_mux_0, and set properties
  set block_name command_mux
  set block_cell_name command_mux_0
  if { [catch {set command_mux_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $command_mux_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: core_buffer_0, and set properties
  set core_buffer_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 core_buffer_0 ]
  set_property -dict [ list \
   CONFIG.Empty_Threshold_Assert_Value_axis {2046} \
   CONFIG.Empty_Threshold_Assert_Value_rach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {14} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Application_Type_axis {Packet_FIFO} \
   CONFIG.FIFO_Implementation_axis {Common_Clock_Block_RAM} \
   CONFIG.FIFO_Implementation_rach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Common_Clock_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {2047} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {2048} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
   CONFIG.TUSER_WIDTH {0} \
 ] $core_buffer_0

  # Create instance: core_buffer_1, and set properties
  set core_buffer_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 core_buffer_1 ]
  set_property -dict [ list \
   CONFIG.Empty_Threshold_Assert_Value_axis {2046} \
   CONFIG.Empty_Threshold_Assert_Value_rach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {14} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Application_Type_axis {Packet_FIFO} \
   CONFIG.FIFO_Implementation_axis {Common_Clock_Block_RAM} \
   CONFIG.FIFO_Implementation_rach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Common_Clock_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {2047} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {2048} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
   CONFIG.TUSER_WIDTH {0} \
 ] $core_buffer_1

  # Create instance: core_buffer_2, and set properties
  set core_buffer_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 core_buffer_2 ]
  set_property -dict [ list \
   CONFIG.Empty_Threshold_Assert_Value_axis {2046} \
   CONFIG.Empty_Threshold_Assert_Value_rach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {14} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Application_Type_axis {Packet_FIFO} \
   CONFIG.FIFO_Implementation_axis {Common_Clock_Block_RAM} \
   CONFIG.FIFO_Implementation_rach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Common_Clock_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {2047} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {2048} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
   CONFIG.TUSER_WIDTH {0} \
 ] $core_buffer_2

  # Create instance: core_buffer_3, and set properties
  set core_buffer_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 core_buffer_3 ]
  set_property -dict [ list \
   CONFIG.Empty_Threshold_Assert_Value_axis {2046} \
   CONFIG.Empty_Threshold_Assert_Value_rach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {14} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Application_Type_axis {Packet_FIFO} \
   CONFIG.FIFO_Implementation_axis {Common_Clock_Block_RAM} \
   CONFIG.FIFO_Implementation_rach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Common_Clock_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {2047} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {2048} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
   CONFIG.TUSER_WIDTH {0} \
 ] $core_buffer_3

  # Create instance: databuf_0, and set properties
  set databuf_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 databuf_0 ]
  set_property -dict [ list \
   CONFIG.C_SIZE {8} \
 ] $databuf_0

  # Create instance: databuf_1, and set properties
  set databuf_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 databuf_1 ]
  set_property -dict [ list \
   CONFIG.C_SIZE {8} \
 ] $databuf_1

  # Create instance: databuf_2, and set properties
  set databuf_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 databuf_2 ]
  set_property -dict [ list \
   CONFIG.C_SIZE {8} \
 ] $databuf_2

  # Create instance: databuf_3, and set properties
  set databuf_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 databuf_3 ]
  set_property -dict [ list \
   CONFIG.C_SIZE {8} \
 ] $databuf_3

  # Create instance: dataclkbuf_0, and set properties
  set dataclkbuf_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 dataclkbuf_0 ]

  # Create instance: dataclkbuf_1, and set properties
  set dataclkbuf_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 dataclkbuf_1 ]

  # Create instance: dataclkbuf_2, and set properties
  set dataclkbuf_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 dataclkbuf_2 ]

  # Create instance: dataclkbuf_3, and set properties
  set dataclkbuf_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 dataclkbuf_3 ]

  # Create instance: ddr4_0, and set properties
  set ddr4_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ddr4:2.2 ddr4_0 ]
  set_property -dict [ list \
   CONFIG.ADDN_UI_CLKOUT1_FREQ_HZ {100} \
   CONFIG.ADDN_UI_CLKOUT2_FREQ_HZ {40} \
   CONFIG.C0.BANK_GROUP_WIDTH {1} \
   CONFIG.C0.DDR4_AxiAddressWidth {31} \
   CONFIG.C0.DDR4_AxiDataWidth {512} \
   CONFIG.C0.DDR4_CLKFBOUT_MULT {4} \
   CONFIG.C0.DDR4_DataWidth {64} \
   CONFIG.C0.DDR4_InputClockPeriod {3332} \
   CONFIG.C0.DDR4_MemoryPart {MT40A256M16LY-062E} \
   CONFIG.C0_CLOCK_BOARD_INTERFACE {default_sysclk_300} \
   CONFIG.C0_DDR4_BOARD_INTERFACE {ddr4_sdram_062} \
   CONFIG.RESET_BOARD_INTERFACE {reset} \
 ] $ddr4_0

  # Create instance: eight_3_encode_0, and set properties
  set block_name eight_3_encode
  set block_cell_name eight_3_encode_0
  if { [catch {set eight_3_encode_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $eight_3_encode_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: elapsed_time_0, and set properties
  set block_name elapsed_time
  set block_cell_name elapsed_time_0
  if { [catch {set elapsed_time_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $elapsed_time_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  set_property -dict [ list \
   CONFIG.POLARITY {ACTIVE_HIGH} \
 ] [get_bd_pins /elapsed_time_0/reset]

  # Create instance: gpio_slice_0, and set properties
  set gpio_slice_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_0 ]

  # Create instance: gpio_slice_1, and set properties
  set gpio_slice_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_1 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {1} \
   CONFIG.DIN_TO {1} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_1

  # Create instance: gpio_slice_12_10, and set properties
  set gpio_slice_12_10 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_12_10 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {12} \
   CONFIG.DIN_TO {10} \
   CONFIG.DOUT_WIDTH {3} \
 ] $gpio_slice_12_10

  # Create instance: gpio_slice_17_16, and set properties
  set gpio_slice_17_16 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_17_16 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {17} \
   CONFIG.DIN_TO {16} \
   CONFIG.DOUT_WIDTH {2} \
 ] $gpio_slice_17_16

  # Create instance: gpio_slice_2, and set properties
  set gpio_slice_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_2 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {2} \
   CONFIG.DIN_TO {2} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_2

  # Create instance: gpio_slice_25_18, and set properties
  set gpio_slice_25_18 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_25_18 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {25} \
   CONFIG.DIN_TO {18} \
   CONFIG.DOUT_WIDTH {8} \
 ] $gpio_slice_25_18

  # Create instance: gpio_slice_3, and set properties
  set gpio_slice_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_3 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {3} \
   CONFIG.DIN_TO {3} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_3

  # Create instance: gpio_slice_8_4, and set properties
  set gpio_slice_8_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_8_4 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {8} \
   CONFIG.DIN_TO {4} \
   CONFIG.DOUT_WIDTH {5} \
 ] $gpio_slice_8_4

  # Create instance: gpio_slice_9, and set properties
  set gpio_slice_9 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_9 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {9} \
   CONFIG.DIN_TO {9} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_9

  # Create instance: gpio_slice_13, and set properties
  set gpio_slice_13 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_13 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {13} \
   CONFIG.DIN_TO {13} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_13

  # Create instance: gpio_slice_14, and set properties
  set gpio_slice_14 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_14 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {14} \
   CONFIG.DIN_TO {14} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_14

  # Create instance: gpio_slice_15, and set properties
  set gpio_slice_15 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_15 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {15} \
   CONFIG.DIN_TO {15} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_15

  # Create instance: gpio_slice_26, and set properties
  set gpio_slice_26 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_26 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {26} \
   CONFIG.DIN_TO {26} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_26

  # Create instance: gpio_slice_27, and set properties
  set gpio_slice_27 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 gpio_slice_27 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {27} \
   CONFIG.DIN_TO {27} \
   CONFIG.DOUT_WIDTH {1} \
 ] $gpio_slice_27

  # Create instance: inverter, and set properties
  set inverter [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_reduced_logic:2.0 inverter ]
  set_property -dict [ list \
   CONFIG.C_OPERATION {xor} \
   CONFIG.C_SIZE {2} \
   CONFIG.LOGO_FILE {data/sym_xorgate.png} \
 ] $inverter

  # Create instance: logic_one, and set properties
  set logic_one [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 logic_one ]

  # Create instance: mdm_1, and set properties
  set mdm_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:mdm:3.2 mdm_1 ]

  # Create instance: microblaze_0, and set properties
  set microblaze_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:microblaze:11.0 microblaze_0 ]
  set_property -dict [ list \
   CONFIG.C_ADDR_TAG_BITS {18} \
   CONFIG.C_CACHE_BYTE_SIZE {8192} \
   CONFIG.C_DCACHE_ADDR_TAG {18} \
   CONFIG.C_DCACHE_BYTE_SIZE {8192} \
   CONFIG.C_DEBUG_ENABLED {1} \
   CONFIG.C_D_AXI {1} \
   CONFIG.C_D_LMB {1} \
   CONFIG.C_I_LMB {1} \
   CONFIG.C_USE_DCACHE {1} \
   CONFIG.C_USE_ICACHE {1} \
 ] $microblaze_0

  # Create instance: microblaze_0_local_memory
  create_hier_cell_microblaze_0_local_memory [current_bd_instance .] microblaze_0_local_memory

  # Create instance: obuf_asic_rst, and set properties
  set obuf_asic_rst [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_asic_rst ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_asic_rst

  # Create instance: obuf_epp, and set properties
  set obuf_epp [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_epp ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_epp

  # Create instance: obuf_ext_tp, and set properties
  set obuf_ext_tp [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_ext_tp ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_ext_tp

  # Create instance: obuf_refclk, and set properties
  set obuf_refclk [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_refclk ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_refclk

  # Create instance: obuf_serclk, and set properties
  set obuf_serclk [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_serclk ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_serclk

  # Create instance: obuf_shutter, and set properties
  set obuf_shutter [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_shutter ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_shutter

  # Create instance: obuf_spiclk, and set properties
  set obuf_spiclk [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_spiclk ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_spiclk

  # Create instance: obuf_t0sync, and set properties
  set obuf_t0sync [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.1 obuf_t0sync ]
  set_property -dict [ list \
   CONFIG.C_BUF_TYPE {OBUFDS} \
 ] $obuf_t0sync

  # Create instance: pll_mon_mux_0, and set properties
  set block_name pll_mon_mux
  set block_cell_name pll_mon_mux_0
  if { [catch {set pll_mon_mux_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $pll_mon_mux_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: reset_sync_0, and set properties
  set block_name reset_sync
  set block_cell_name reset_sync_0
  if { [catch {set reset_sync_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2095 -severity "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $reset_sync_0 eq "" } {
     catch {common::send_gid_msg -ssname BD::TCL -id 2096 -severity "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: rst_clk_wiz_1_100M, and set properties
  set rst_clk_wiz_1_100M [ create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rst_clk_wiz_1_100M ]
  set_property -dict [ list \
   CONFIG.RESET_BOARD_INTERFACE {Custom} \
   CONFIG.USE_BOARD_FLOW {true} \
 ] $rst_clk_wiz_1_100M

  # Create instance: slice_2_1_a, and set properties
  set slice_2_1_a [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 slice_2_1_a ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {2} \
   CONFIG.DIN_TO {1} \
   CONFIG.DIN_WIDTH {8} \
   CONFIG.DOUT_WIDTH {2} \
 ] $slice_2_1_a

  # Create instance: slice_2_1_b, and set properties
  set slice_2_1_b [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 slice_2_1_b ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {2} \
   CONFIG.DIN_TO {1} \
   CONFIG.DIN_WIDTH {8} \
   CONFIG.DOUT_WIDTH {2} \
 ] $slice_2_1_b

  # Create instance: slice_2_1_c, and set properties
  set slice_2_1_c [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 slice_2_1_c ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {2} \
   CONFIG.DIN_TO {1} \
   CONFIG.DIN_WIDTH {8} \
   CONFIG.DOUT_WIDTH {2} \
 ] $slice_2_1_c

  # Create instance: slice_2_1_d, and set properties
  set slice_2_1_d [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 slice_2_1_d ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {2} \
   CONFIG.DIN_TO {1} \
   CONFIG.DIN_WIDTH {8} \
   CONFIG.DOUT_WIDTH {2} \
 ] $slice_2_1_d

  # Create instance: system_management_wiz_0, and set properties
  set system_management_wiz_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:system_management_wiz:1.3 system_management_wiz_0 ]
  set_property -dict [ list \
   CONFIG.CHANNEL_AVERAGING {16} \
   CONFIG.CHANNEL_ENABLE_VBRAM {true} \
   CONFIG.CHANNEL_ENABLE_VCCAUX {true} \
   CONFIG.CHANNEL_ENABLE_VCCINT {true} \
   CONFIG.CHANNEL_ENABLE_VP_VN {false} \
   CONFIG.CHANNEL_ENABLE_VREFN {false} \
   CONFIG.CHANNEL_ENABLE_VREFP {false} \
   CONFIG.ENABLE_RESET {false} \
   CONFIG.INTERFACE_SELECTION {Enable_AXI} \
   CONFIG.OT_ALARM {false} \
   CONFIG.SEQUENCER_MODE {Continuous} \
   CONFIG.SINGLE_CHANNEL_SELECTION {VCCINT} \
   CONFIG.SINGLE_CHANNEL_SELECTION_SENSOR {VCCINT} \
   CONFIG.SYSMONE1_STARUP_SELECTION {channel_sequencer} \
   CONFIG.USER_TEMP_ALARM {true} \
   CONFIG.VCCAUX_ALARM {true} \
   CONFIG.VCCINT_ALARM {true} \
 ] $system_management_wiz_0

  # Create instance: testpoint_concat, and set properties
  set testpoint_concat [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 testpoint_concat ]
  set_property -dict [ list \
   CONFIG.IN3_WIDTH {5} \
   CONFIG.NUM_PORTS {4} \
 ] $testpoint_concat

  # Create instance: timepix3_command_out_0, and set properties
  set timepix3_command_out_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:timepix3_command_out:1.0 timepix3_command_out_0 ]

  # Create instance: timepix_shutter_0, and set properties
  set timepix_shutter_0 [ create_bd_cell -type ip -vlnv xilinx.com:user:timepix_shutter:1.0 timepix_shutter_0 ]

  # Create instance: transmit_fifo, and set properties
  set transmit_fifo [ create_bd_cell -type ip -vlnv xilinx.com:ip:fifo_generator:13.2 transmit_fifo ]
  set_property -dict [ list \
   CONFIG.Empty_Threshold_Assert_Value_axis {65534} \
   CONFIG.Empty_Threshold_Assert_Value_rach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wach {14} \
   CONFIG.Empty_Threshold_Assert_Value_wrch {14} \
   CONFIG.Enable_Data_Counts_axis {true} \
   CONFIG.Enable_TLAST {true} \
   CONFIG.FIFO_Application_Type_axis {Packet_FIFO} \
   CONFIG.FIFO_Implementation_axis {Common_Clock_Block_RAM} \
   CONFIG.FIFO_Implementation_rach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_rdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wach {Common_Clock_Distributed_RAM} \
   CONFIG.FIFO_Implementation_wdch {Common_Clock_Builtin_FIFO} \
   CONFIG.FIFO_Implementation_wrch {Common_Clock_Distributed_RAM} \
   CONFIG.Full_Threshold_Assert_Value_axis {65535} \
   CONFIG.Full_Threshold_Assert_Value_rach {15} \
   CONFIG.Full_Threshold_Assert_Value_wach {15} \
   CONFIG.Full_Threshold_Assert_Value_wrch {15} \
   CONFIG.HAS_TKEEP {true} \
   CONFIG.INTERFACE_TYPE {AXI_STREAM} \
   CONFIG.Input_Depth_axis {65536} \
   CONFIG.Reset_Type {Asynchronous_Reset} \
   CONFIG.TDATA_NUM_BYTES {8} \
   CONFIG.TKEEP_WIDTH {8} \
   CONFIG.TSTRB_WIDTH {8} \
   CONFIG.TUSER_WIDTH {0} \
 ] $transmit_fifo

  # Create instance: util_reduced_logic_0, and set properties
  set util_reduced_logic_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:util_reduced_logic:2.0 util_reduced_logic_0 ]
  set_property -dict [ list \
   CONFIG.C_OPERATION {or} \
   CONFIG.C_SIZE {4} \
   CONFIG.LOGO_FILE {data/sym_orgate.png} \
 ] $util_reduced_logic_0

  # Create instance: xlconcat_0, and set properties
  set xlconcat_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_0 ]

  # Create instance: xlconcat_2, and set properties
  set xlconcat_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_2 ]
  set_property -dict [ list \
   CONFIG.IN0_WIDTH {2} \
   CONFIG.IN1_WIDTH {2} \
   CONFIG.IN2_WIDTH {4} \
   CONFIG.IN3_WIDTH {2} \
   CONFIG.NUM_PORTS {3} \
 ] $xlconcat_2

  # Create instance: xlconcat_4, and set properties
  set xlconcat_4 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_4 ]
  set_property -dict [ list \
   CONFIG.IN1_WIDTH {3} \
 ] $xlconcat_4

  # Create instance: xlconcat_5, and set properties
  set xlconcat_5 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_5 ]

  # Create instance: xlconcat_6, and set properties
  set xlconcat_6 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 xlconcat_6 ]
  set_property -dict [ list \
   CONFIG.NUM_PORTS {4} \
 ] $xlconcat_6

  # Create instance: xlconstant_0, and set properties
  set xlconstant_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_0 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $xlconstant_0

  # Create instance: xlconstant_2, and set properties
  set xlconstant_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_2 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {5} \
   CONFIG.CONST_WIDTH {3} \
 ] $xlconstant_2

  # Create instance: xlconstant_3, and set properties
  set xlconstant_3 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_3 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $xlconstant_3

  # Create instance: xlslice_0, and set properties
  set xlslice_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_0 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {2} \
   CONFIG.DIN_WIDTH {42} \
   CONFIG.DOUT_WIDTH {3} \
 ] $xlslice_0

  # Create instance: xlslice_15_8, and set properties
  set xlslice_15_8 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_15_8 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {15} \
   CONFIG.DIN_TO {8} \
   CONFIG.DOUT_WIDTH {8} \
 ] $xlslice_15_8

  # Create instance: xlslice_23_16, and set properties
  set xlslice_23_16 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_23_16 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {23} \
   CONFIG.DIN_TO {16} \
   CONFIG.DOUT_WIDTH {8} \
 ] $xlslice_23_16

  # Create instance: xlslice_31_24, and set properties
  set xlslice_31_24 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_31_24 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {31} \
   CONFIG.DIN_TO {24} \
   CONFIG.DOUT_WIDTH {8} \
 ] $xlslice_31_24

  # Create instance: xlslice_7_0, and set properties
  set xlslice_7_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_7_0 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {7} \
   CONFIG.DOUT_WIDTH {8} \
 ] $xlslice_7_0

  # Create instance: xxv_ethernet_0, and set properties
  set xxv_ethernet_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xxv_ethernet:3.3 xxv_ethernet_0 ]
  set_property -dict [ list \
   CONFIG.DIFFCLK_BOARD_INTERFACE {Custom} \
   CONFIG.GT_GROUP_SELECT {Quad_X0Y2} \
   CONFIG.LANE1_GT_LOC {X0Y9} \
   CONFIG.LANE2_GT_LOC {NA} \
   CONFIG.NUM_OF_CORES {1} \
   CONFIG.USE_BOARD_FLOW {true} \
 ] $xxv_ethernet_0

  # Create interface connections
  connect_bd_intf_net -intf_net TP3X4_datarx_0_axis [get_bd_intf_pins TP3X4_datarx_0/axis] [get_bd_intf_pins core_buffer_0/S_AXIS]
  connect_bd_intf_net -intf_net TP3X4_datarx_1_axis [get_bd_intf_pins TP3X4_datarx_1/axis] [get_bd_intf_pins core_buffer_1/S_AXIS]
  connect_bd_intf_net -intf_net TP3X4_datarx_2_axis [get_bd_intf_pins TP3X4_datarx_2/axis] [get_bd_intf_pins core_buffer_2/S_AXIS]
  connect_bd_intf_net -intf_net TP3X4_datarx_3_axis [get_bd_intf_pins TP3X4_datarx_3/axis] [get_bd_intf_pins core_buffer_3/S_AXIS]
  connect_bd_intf_net -intf_net axi_fifo_mm_s_1_AXI_STR_TXD [get_bd_intf_pins axi_fifo_mm_s_1/AXI_STR_TXD] [get_bd_intf_pins axis_dwidth_converter_0/S_AXIS]
  connect_bd_intf_net -intf_net axi_intc_0_interrupt [get_bd_intf_pins axi_intc_0/interrupt] [get_bd_intf_pins microblaze_0/INTERRUPT]
  connect_bd_intf_net -intf_net axi_smc_M00_AXI [get_bd_intf_pins axi_smc/M00_AXI] [get_bd_intf_pins ddr4_0/C0_DDR4_S_AXI]
  connect_bd_intf_net -intf_net axi_smc_M01_AXI [get_bd_intf_pins axi_smc/M01_AXI] [get_bd_intf_pins timepix3_command_out_0/S00_AXI]
  connect_bd_intf_net -intf_net axi_smc_M02_AXI [get_bd_intf_pins axi_smc/M02_AXI] [get_bd_intf_pins timepix_shutter_0/S00_AXI]
  connect_bd_intf_net -intf_net axi_smc_M03_AXI [get_bd_intf_pins axi_smc/M03_AXI] [get_bd_intf_pins xxv_ethernet_0/s_axi_0]
  connect_bd_intf_net -intf_net axi_smc_M04_AXI [get_bd_intf_pins TP3X4_datarx_3/s00_axi] [get_bd_intf_pins axi_smc/M04_AXI]
  connect_bd_intf_net -intf_net axi_smc_M05_AXI [get_bd_intf_pins TP3X4_datarx_0/s00_axi] [get_bd_intf_pins axi_smc/M05_AXI]
  connect_bd_intf_net -intf_net axi_smc_M06_AXI [get_bd_intf_pins axi_fifo_mm_s_1/S_AXI] [get_bd_intf_pins axi_smc/M06_AXI]
  connect_bd_intf_net -intf_net axi_smc_M07_AXI [get_bd_intf_pins TP3X4_datarx_1/s00_axi] [get_bd_intf_pins axi_smc/M07_AXI]
  connect_bd_intf_net -intf_net axi_smc_M08_AXI [get_bd_intf_pins TP3X4_datarx_2/s00_axi] [get_bd_intf_pins axi_smc/M08_AXI]
  connect_bd_intf_net -intf_net axi_smc_M09_AXI [get_bd_intf_pins axi_smc/M09_AXI] [get_bd_intf_pins axi_uartlite_0/S_AXI]
  connect_bd_intf_net -intf_net axi_smc_M10_AXI [get_bd_intf_pins axi_intc_0/s_axi] [get_bd_intf_pins axi_smc/M10_AXI]
  connect_bd_intf_net -intf_net axi_smc_M11_AXI [get_bd_intf_pins axi_quad_spi_0/AXI_LITE] [get_bd_intf_pins axi_smc/M11_AXI]
  connect_bd_intf_net -intf_net axi_smc_M12_AXI [get_bd_intf_pins axi_smc/M12_AXI] [get_bd_intf_pins axi_timer_0/S_AXI]
  connect_bd_intf_net -intf_net axi_smc_M13_AXI [get_bd_intf_pins axi_smc/M13_AXI] [get_bd_intf_pins system_management_wiz_0/S_AXI_LITE]
  connect_bd_intf_net -intf_net axi_smc_M14_AXI [get_bd_intf_pins axi_gpio_0/S_AXI] [get_bd_intf_pins axi_smc/M14_AXI]
  connect_bd_intf_net -intf_net axi_uartlite_0_UART [get_bd_intf_ports rs232_uart] [get_bd_intf_pins axi_uartlite_0/UART]
  connect_bd_intf_net -intf_net axis_dwidth_converter_0_M_AXIS [get_bd_intf_pins axis_dwidth_converter_0/M_AXIS] [get_bd_intf_pins cc_fifo_2/S_AXIS]
  connect_bd_intf_net -intf_net axis_dwidth_converter_1_M_AXIS [get_bd_intf_pins axi_fifo_mm_s_1/AXI_STR_RXD] [get_bd_intf_pins axis_dwidth_converter_1/M_AXIS]
  connect_bd_intf_net -intf_net axis_switch_0_M00_AXIS [get_bd_intf_pins axis_switch_0/M00_AXIS] [get_bd_intf_pins transmit_fifo/S_AXIS]
  connect_bd_intf_net -intf_net cc_fifo_2_M_AXIS [get_bd_intf_pins axis_switch_0/S04_AXIS] [get_bd_intf_pins cc_fifo_2/M_AXIS]
  connect_bd_intf_net -intf_net cc_fifo_3_M_AXIS [get_bd_intf_pins axis_dwidth_converter_1/S_AXIS] [get_bd_intf_pins cc_fifo_3/M_AXIS]
  connect_bd_intf_net -intf_net core_buffer_0_M_AXIS [get_bd_intf_pins axis_switch_0/S00_AXIS] [get_bd_intf_pins core_buffer_0/M_AXIS]
  connect_bd_intf_net -intf_net core_buffer_1_M_AXIS [get_bd_intf_pins axis_switch_0/S01_AXIS] [get_bd_intf_pins core_buffer_1/M_AXIS]
  connect_bd_intf_net -intf_net core_buffer_2_M_AXIS [get_bd_intf_pins axis_switch_0/S02_AXIS] [get_bd_intf_pins core_buffer_2/M_AXIS]
  connect_bd_intf_net -intf_net core_buffer_3_M_AXIS [get_bd_intf_pins axis_switch_0/S03_AXIS] [get_bd_intf_pins core_buffer_3/M_AXIS]
  connect_bd_intf_net -intf_net ddr4_0_C0_DDR4 [get_bd_intf_ports ddr4_sdram] [get_bd_intf_pins ddr4_0/C0_DDR4]
  connect_bd_intf_net -intf_net default_sysclk_300_1 [get_bd_intf_ports default_sysclk_300] [get_bd_intf_pins ddr4_0/C0_SYS_CLK]
  connect_bd_intf_net -intf_net microblaze_0_M_AXI_DC [get_bd_intf_pins axi_smc/S00_AXI] [get_bd_intf_pins microblaze_0/M_AXI_DC]
  connect_bd_intf_net -intf_net microblaze_0_M_AXI_DP [get_bd_intf_pins axi_smc/S01_AXI] [get_bd_intf_pins microblaze_0/M_AXI_DP]
  connect_bd_intf_net -intf_net microblaze_0_M_AXI_IC [get_bd_intf_pins axi_smc/S02_AXI] [get_bd_intf_pins microblaze_0/M_AXI_IC]
  connect_bd_intf_net -intf_net microblaze_0_debug [get_bd_intf_pins mdm_1/MBDEBUG_0] [get_bd_intf_pins microblaze_0/DEBUG]
  connect_bd_intf_net -intf_net microblaze_0_dlmb_1 [get_bd_intf_pins microblaze_0/DLMB] [get_bd_intf_pins microblaze_0_local_memory/DLMB]
  connect_bd_intf_net -intf_net microblaze_0_ilmb_1 [get_bd_intf_pins microblaze_0/ILMB] [get_bd_intf_pins microblaze_0_local_memory/ILMB]
  connect_bd_intf_net -intf_net transmit_fifo_M_AXIS [get_bd_intf_pins transmit_fifo/M_AXIS] [get_bd_intf_pins xxv_ethernet_0/axis_tx_0]
  connect_bd_intf_net -intf_net user_prog_clock_1 [get_bd_intf_ports user_prog_clock] [get_bd_intf_pins xxv_ethernet_0/gt_ref_clk]
  connect_bd_intf_net -intf_net xxv_ethernet_0_axis_rx_1 [get_bd_intf_pins cc_fifo_3/S_AXIS] [get_bd_intf_pins xxv_ethernet_0/axis_rx_0]
  connect_bd_intf_net -intf_net xxv_ethernet_0_gt_serial_port [get_bd_intf_ports gt_rtl] [get_bd_intf_pins xxv_ethernet_0/gt_serial_port]

  # Create port connections
  connect_bd_net -net ASIC0_Clk_n_1 [get_bd_ports ASIC0_Clk_n] [get_bd_pins dataclkbuf_0/IBUF_DS_N]
  connect_bd_net -net ASIC0_Clk_p_1 [get_bd_ports ASIC0_Clk_p] [get_bd_pins dataclkbuf_0/IBUF_DS_P]
  connect_bd_net -net ASIC1_Clk_n_1 [get_bd_ports ASIC1_Clk_n] [get_bd_pins dataclkbuf_1/IBUF_DS_N]
  connect_bd_net -net ASIC1_Clk_p_1 [get_bd_ports ASIC1_Clk_p] [get_bd_pins dataclkbuf_1/IBUF_DS_P]
  connect_bd_net -net ASIC1_Data_n_1 [get_bd_ports ASIC1_Data_n] [get_bd_pins databuf_1/IBUF_DS_N]
  connect_bd_net -net ASIC1_Data_p_1 [get_bd_ports ASIC1_Data_p] [get_bd_pins databuf_1/IBUF_DS_P]
  connect_bd_net -net ASIC2_Clk_n_1 [get_bd_ports ASIC2_Clk_n] [get_bd_pins dataclkbuf_2/IBUF_DS_N]
  connect_bd_net -net ASIC2_Clk_p_1 [get_bd_ports ASIC2_Clk_p] [get_bd_pins dataclkbuf_2/IBUF_DS_P]
  connect_bd_net -net ASIC2_Data_n_1 [get_bd_ports ASIC2_Data_n] [get_bd_pins databuf_2/IBUF_DS_N]
  connect_bd_net -net ASIC2_Data_p_1 [get_bd_ports ASIC2_Data_p] [get_bd_pins databuf_2/IBUF_DS_P]
  connect_bd_net -net ASIC3_Clk_n_1 [get_bd_ports ASIC3_Clk_n] [get_bd_pins dataclkbuf_3/IBUF_DS_N]
  connect_bd_net -net ASIC3_Clk_p_1 [get_bd_ports ASIC3_Clk_p] [get_bd_pins dataclkbuf_3/IBUF_DS_P]
  connect_bd_net -net ASIC3_Data_n_1 [get_bd_ports ASIC3_Data_n] [get_bd_pins databuf_3/IBUF_DS_N]
  connect_bd_net -net ASIC3_Data_p_1 [get_bd_ports ASIC3_Data_p] [get_bd_pins databuf_3/IBUF_DS_P]
  connect_bd_net -net IBUF_DS_N_0_1 [get_bd_ports ASIC0_Data_n] [get_bd_pins databuf_0/IBUF_DS_N]
  connect_bd_net -net IBUF_DS_P_0_1 [get_bd_ports ASIC0_Data_p] [get_bd_pins databuf_0/IBUF_DS_P]
  connect_bd_net -net Net [get_bd_pins TP3X4_datarx_0/trigger] [get_bd_pins TP3X4_datarx_1/trigger] [get_bd_pins TP3X4_datarx_2/trigger] [get_bd_pins TP3X4_datarx_3/trigger] [get_bd_pins timepix_shutter_0/trig_out_unsync]
  connect_bd_net -net TP3X4_datarx_0_hold_ET [get_bd_pins elapsed_time_0/hold] [get_bd_pins util_reduced_logic_0/Res] [get_bd_pins xlconcat_4/In0]
  connect_bd_net -net TP3X4_datarx_0_hold_ET1 [get_bd_pins TP3X4_datarx_0/hold_ET] [get_bd_pins xlconcat_6/In0]
  connect_bd_net -net TP3X4_datarx_0_testpoints [get_bd_pins TP3X4_datarx_0/testpoints] [get_bd_pins slice_2_1_a/Din]
  connect_bd_net -net TP3X4_datarx_1_hold_ET [get_bd_pins TP3X4_datarx_1/hold_ET] [get_bd_pins xlconcat_6/In1]
  connect_bd_net -net TP3X4_datarx_1_testpoints [get_bd_pins TP3X4_datarx_1/testpoints] [get_bd_pins slice_2_1_b/Din]
  connect_bd_net -net TP3X4_datarx_2_hold_ET [get_bd_pins TP3X4_datarx_2/hold_ET] [get_bd_pins xlconcat_6/In2]
  connect_bd_net -net TP3X4_datarx_2_testpoints [get_bd_pins TP3X4_datarx_2/testpoints] [get_bd_pins slice_2_1_c/Din]
  connect_bd_net -net TP3X4_datarx_3_hold_ET [get_bd_pins TP3X4_datarx_3/hold_ET] [get_bd_pins xlconcat_6/In3]
  connect_bd_net -net TP3X4_datarx_3_testpoints [get_bd_pins TP3X4_datarx_3/testpoints] [get_bd_pins slice_2_1_d/Din]
  connect_bd_net -net axi_fifo_mm_s_1_s2mm_prmry_reset_out_n [get_bd_pins axi_fifo_mm_s_1/s2mm_prmry_reset_out_n] [get_bd_pins axis_dwidth_converter_1/aresetn] [get_bd_pins cc_fifo_3/s_aresetn]
  connect_bd_net -net axi_gpio_0_gpio2_io_o [get_bd_pins axi_gpio_0/gpio2_io_o] [get_bd_pins xlslice_15_8/Din] [get_bd_pins xlslice_23_16/Din] [get_bd_pins xlslice_31_24/Din] [get_bd_pins xlslice_7_0/Din]
  connect_bd_net -net axi_gpio_0_gpio_io_o [get_bd_pins axi_gpio_0/gpio_io_o] [get_bd_pins gpio_slice_0/Din] [get_bd_pins gpio_slice_1/Din] [get_bd_pins gpio_slice_12_10/Din] [get_bd_pins gpio_slice_13/Din] [get_bd_pins gpio_slice_14/Din] [get_bd_pins gpio_slice_15/Din] [get_bd_pins gpio_slice_17_16/Din] [get_bd_pins gpio_slice_2/Din] [get_bd_pins gpio_slice_25_18/Din] [get_bd_pins gpio_slice_26/Din] [get_bd_pins gpio_slice_27/Din] [get_bd_pins gpio_slice_3/Din] [get_bd_pins gpio_slice_8_4/Din] [get_bd_pins gpio_slice_9/Din]
  connect_bd_net -net axi_quad_spi_0_io0_o [get_bd_ports spi_mosi] [get_bd_pins axi_quad_spi_0/io0_o]
  connect_bd_net -net axi_quad_spi_0_sck_o [get_bd_pins axi_quad_spi_0/sck_o] [get_bd_pins obuf_spiclk/OBUF_IN]
  connect_bd_net -net axi_quad_spi_0_ss_o [get_bd_pins axi_quad_spi_0/ss_o] [get_bd_pins eight_3_encode_0/din]
  connect_bd_net -net axi_timer_0_interrupt [get_bd_pins axi_timer_0/interrupt] [get_bd_pins xlconcat_5/In1]
  connect_bd_net -net axis_switch_0_s_decode_err [get_bd_pins axis_switch_0/s_decode_err] [get_bd_pins testpoint_concat/In3]
  connect_bd_net -net clk_wiz_0_clk_out1 [get_bd_pins clk_wiz_0/clk_out1] [get_bd_pins elapsed_time_0/clk0]
  connect_bd_net -net clk_wiz_0_clk_out2 [get_bd_pins clk_wiz_0/clk_out2] [get_bd_pins elapsed_time_0/clk1]
  connect_bd_net -net clk_wiz_0_clk_out3 [get_bd_pins clk_wiz_0/clk_out3] [get_bd_pins elapsed_time_0/clk2]
  connect_bd_net -net clk_wiz_0_clk_out4 [get_bd_pins clk_wiz_0/clk_out4] [get_bd_pins elapsed_time_0/clk3]
  connect_bd_net -net command_mux_0_enable_n [get_bd_ports enable_n] [get_bd_pins command_mux_0/enable_n]
  connect_bd_net -net command_mux_0_enable_p [get_bd_ports enable_p] [get_bd_pins command_mux_0/enable_p]
  connect_bd_net -net command_mux_0_serdata_n [get_bd_ports serdata_n] [get_bd_pins command_mux_0/serdata_n]
  connect_bd_net -net command_mux_0_serdata_p [get_bd_ports serdata_p] [get_bd_pins command_mux_0/serdata_p]
  connect_bd_net -net databuf_1_IBUF_OUT [get_bd_pins TP3X4_datarx_1/ser_data] [get_bd_pins databuf_1/IBUF_OUT]
  connect_bd_net -net databuf_2_IBUF_OUT [get_bd_pins TP3X4_datarx_2/ser_data] [get_bd_pins databuf_2/IBUF_OUT]
  connect_bd_net -net databuf_3_IBUF_OUT [get_bd_pins TP3X4_datarx_3/ser_data] [get_bd_pins databuf_3/IBUF_OUT]
  connect_bd_net -net dataclkbuf_0_IBUF_OUT [get_bd_pins TP3X4_datarx_0/data_clk] [get_bd_pins dataclkbuf_0/IBUF_OUT]
  connect_bd_net -net dataclkbuf_1_IBUF_OUT [get_bd_pins TP3X4_datarx_0/ser_data] [get_bd_pins databuf_0/IBUF_OUT]
  connect_bd_net -net dataclkbuf_1_IBUF_OUT1 [get_bd_pins TP3X4_datarx_1/data_clk] [get_bd_pins dataclkbuf_1/IBUF_OUT]
  connect_bd_net -net dataclkbuf_2_IBUF_OUT [get_bd_pins TP3X4_datarx_2/data_clk] [get_bd_pins dataclkbuf_2/IBUF_OUT]
  connect_bd_net -net dataclkbuf_3_IBUF_OUT [get_bd_pins bufg_0/BUFG_I] [get_bd_pins dataclkbuf_3/IBUF_OUT]
  connect_bd_net -net ddr3_0_c0_ddr3_ui_clk [get_bd_pins TP3X4_datarx_0/s00_axi_aclk] [get_bd_pins TP3X4_datarx_1/s00_axi_aclk] [get_bd_pins TP3X4_datarx_2/s00_axi_aclk] [get_bd_pins TP3X4_datarx_3/s00_axi_aclk] [get_bd_pins axi_fifo_mm_s_1/s_axi_aclk] [get_bd_pins axi_gpio_0/s_axi_aclk] [get_bd_pins axi_intc_0/s_axi_aclk] [get_bd_pins axi_quad_spi_0/ext_spi_clk] [get_bd_pins axi_quad_spi_0/s_axi_aclk] [get_bd_pins axi_smc/aclk] [get_bd_pins axi_timer_0/s_axi_aclk] [get_bd_pins axi_uartlite_0/s_axi_aclk] [get_bd_pins axis_dwidth_converter_0/aclk] [get_bd_pins axis_dwidth_converter_1/aclk] [get_bd_pins cc_fifo_2/s_aclk] [get_bd_pins cc_fifo_3/m_aclk] [get_bd_pins clk_wiz_0/clk_in1] [get_bd_pins ddr4_0/addn_ui_clkout1] [get_bd_pins microblaze_0/Clk] [get_bd_pins microblaze_0_local_memory/LMB_Clk] [get_bd_pins rst_clk_wiz_1_100M/slowest_sync_clk] [get_bd_pins system_management_wiz_0/s_axi_aclk] [get_bd_pins timepix3_command_out_0/s00_axi_aclk] [get_bd_pins timepix_shutter_0/s00_axi_aclk] [get_bd_pins xxv_ethernet_0/dclk] [get_bd_pins xxv_ethernet_0/s_axi_aclk_0]
  connect_bd_net -net ddr4_0_addn_ui_clkout2 [get_bd_pins ddr4_0/addn_ui_clkout2] [get_bd_pins reset_sync_0/clk] [get_bd_pins timepix3_command_out_0/serial_clk]
  connect_bd_net -net ddr4_0_c0_ddr4_ui_clk [get_bd_pins axi_smc/aclk1] [get_bd_pins ddr4_0/c0_ddr4_ui_clk]
  connect_bd_net -net eight_3_encode_0_dout [get_bd_ports spi_sel] [get_bd_pins eight_3_encode_0/dout]
  connect_bd_net -net elapsed_time_0_elapsed_time [get_bd_pins TP3X4_datarx_0/high_res_ET] [get_bd_pins TP3X4_datarx_1/high_res_ET] [get_bd_pins TP3X4_datarx_2/high_res_ET] [get_bd_pins TP3X4_datarx_3/high_res_ET] [get_bd_pins elapsed_time_0/elapsed_time] [get_bd_pins xlslice_0/Din]
  connect_bd_net -net ext_trigger_in_0_1 [get_bd_ports ext_trigger_in] [get_bd_pins timepix_shutter_0/ext_trigger_in]
  connect_bd_net -net gpio_slice_10_9_Dout [get_bd_pins command_mux_0/sel] [get_bd_pins gpio_slice_12_10/Dout]
  connect_bd_net -net gpio_slice_13_Dout [get_bd_pins gpio_slice_13/Dout] [get_bd_pins xxv_ethernet_0/ctl_tx_send_rfi_0]
  connect_bd_net -net gpio_slice_14_Dout [get_bd_pins gpio_slice_14/Dout] [get_bd_pins xxv_ethernet_0/ctl_tx_send_idle_0]
  connect_bd_net -net gpio_slice_15_Dout [get_bd_pins gpio_slice_15/Dout] [get_bd_pins xxv_ethernet_0/ctl_tx_send_lfi_0]
  connect_bd_net -net gpio_slice_17_16_Dout [get_bd_pins gpio_slice_17_16/Dout] [get_bd_pins pll_mon_mux_0/sel]
  connect_bd_net -net gpio_slice_1_Dout [get_bd_pins gpio_slice_1/Dout] [get_bd_pins obuf_epp/OBUF_IN]
  connect_bd_net -net gpio_slice_25_18_Dout [get_bd_pins TP3X4_datarx_0/max_UDP_pkt_time] [get_bd_pins TP3X4_datarx_1/max_UDP_pkt_time] [get_bd_pins TP3X4_datarx_2/max_UDP_pkt_time] [get_bd_pins TP3X4_datarx_3/max_UDP_pkt_time] [get_bd_pins gpio_slice_25_18/Dout]
  connect_bd_net -net gpio_slice_26_Dout [get_bd_pins TP3X4_datarx_0/inhibit_pseudo_resp] [get_bd_pins TP3X4_datarx_1/inhibit_pseudo_resp] [get_bd_pins TP3X4_datarx_2/inhibit_pseudo_resp] [get_bd_pins TP3X4_datarx_3/inhibit_pseudo_resp] [get_bd_pins gpio_slice_26/Dout]
  connect_bd_net -net gpio_slice_27_Dout [get_bd_pins gpio_slice_27/Dout] [get_bd_pins timepix3_command_out_0/send_44_on_trig]
  connect_bd_net -net gpio_slice_2_Dout [get_bd_pins gpio_slice_2/Dout] [get_bd_pins obuf_ext_tp/OBUF_IN]
  connect_bd_net -net gpio_slice_3_Dout1 [get_bd_pins gpio_slice_3/Dout] [get_bd_pins reset_sync_0/res_in]
  connect_bd_net -net gpio_slice_4_Dout [get_bd_pins axis_switch_0/s_req_suppress] [get_bd_pins gpio_slice_8_4/Dout]
  connect_bd_net -net gpio_slice_9_Dout [get_bd_ports pwr_enable] [get_bd_pins gpio_slice_9/Dout]
  connect_bd_net -net in_n_0_1 [get_bd_ports pllmon_n] [get_bd_pins pll_mon_mux_0/in_n]
  connect_bd_net -net in_p_0_1 [get_bd_ports pllmon_p] [get_bd_pins pll_mon_mux_0/in_p]
  connect_bd_net -net io1_i_0_1 [get_bd_ports spi_miso] [get_bd_pins axi_quad_spi_0/io1_i]
  connect_bd_net -net logic_one_dout [get_bd_pins logic_one/dout] [get_bd_pins xlconcat_0/In1]
  connect_bd_net -net mdm_1_debug_sys_rst [get_bd_pins mdm_1/Debug_SYS_Rst] [get_bd_pins rst_clk_wiz_1_100M/mb_debug_sys_rst]
  connect_bd_net -net obuf_asic_rst_OBUF_DS_N [get_bd_ports asic_rst_n] [get_bd_pins obuf_asic_rst/OBUF_DS_N]
  connect_bd_net -net obuf_asic_rst_OBUF_DS_P [get_bd_ports asic_rst_p] [get_bd_pins obuf_asic_rst/OBUF_DS_P]
  connect_bd_net -net obuf_epp1_OBUF_DS_N [get_bd_ports ext_tp_n] [get_bd_pins obuf_ext_tp/OBUF_DS_N]
  connect_bd_net -net obuf_epp1_OBUF_DS_P [get_bd_ports ext_tp_p] [get_bd_pins obuf_ext_tp/OBUF_DS_P]
  connect_bd_net -net obuf_epp_OBUF_DS_N [get_bd_ports epp_n] [get_bd_pins obuf_epp/OBUF_DS_N]
  connect_bd_net -net obuf_epp_OBUF_DS_P [get_bd_ports epp_p] [get_bd_pins obuf_epp/OBUF_DS_P]
  connect_bd_net -net obuf_refclk_OBUF_DS_N [get_bd_ports refclk_n] [get_bd_pins obuf_refclk/OBUF_DS_N]
  connect_bd_net -net obuf_refclk_OBUF_DS_P [get_bd_ports refclk_p] [get_bd_pins obuf_refclk/OBUF_DS_P]
  connect_bd_net -net obuf_serclk_OBUF_DS_N [get_bd_ports serclk_n] [get_bd_pins obuf_serclk/OBUF_DS_N]
  connect_bd_net -net obuf_serclk_OBUF_DS_P [get_bd_ports serclk_p] [get_bd_pins obuf_serclk/OBUF_DS_P]
  connect_bd_net -net obuf_shutter_OBUF_DS_N [get_bd_ports shutter_n] [get_bd_pins obuf_shutter/OBUF_DS_N]
  connect_bd_net -net obuf_shutter_OBUF_DS_P [get_bd_ports shutter_p] [get_bd_pins obuf_shutter/OBUF_DS_P]
  connect_bd_net -net obuf_spiclk_OBUF_DS_N [get_bd_ports spi_sclk_n] [get_bd_pins obuf_spiclk/OBUF_DS_N]
  connect_bd_net -net obuf_spiclk_OBUF_DS_P [get_bd_ports spi_sclk_p] [get_bd_pins obuf_spiclk/OBUF_DS_P]
  connect_bd_net -net obuf_t0sync_OBUF_DS_N [get_bd_ports t0sync_n] [get_bd_pins obuf_t0sync/OBUF_DS_N]
  connect_bd_net -net obuf_t0sync_OBUF_DS_P [get_bd_ports t0sync_p] [get_bd_pins obuf_t0sync/OBUF_DS_P]
  connect_bd_net -net pll_mon_mux_0_sig_out [get_bd_ports pllmon_out] [get_bd_pins pll_mon_mux_0/sig_out]
  connect_bd_net -net reset_1 [get_bd_ports reset] [get_bd_pins ddr4_0/sys_rst] [get_bd_pins rst_clk_wiz_1_100M/ext_reset_in]
  connect_bd_net -net reset_sync_0_res_out_n [get_bd_pins TP3X4_datarx_0/global_timer_reset] [get_bd_pins TP3X4_datarx_1/global_timer_reset] [get_bd_pins TP3X4_datarx_2/global_timer_reset] [get_bd_pins TP3X4_datarx_3/global_timer_reset] [get_bd_pins elapsed_time_0/reset] [get_bd_pins obuf_t0sync/OBUF_IN] [get_bd_pins reset_sync_0/res_out_n] [get_bd_pins timepix3_command_out_0/reset_44_timer]
  connect_bd_net -net rst_clk_wiz_1_100M_bus_struct_reset [get_bd_pins microblaze_0_local_memory/SYS_Rst] [get_bd_pins rst_clk_wiz_1_100M/bus_struct_reset]
  connect_bd_net -net rst_clk_wiz_1_100M_mb_reset [get_bd_pins microblaze_0/Reset] [get_bd_pins rst_clk_wiz_1_100M/mb_reset]
  connect_bd_net -net rst_clk_wiz_1_100M_peripheral_aresetn [get_bd_pins axi_smc/aresetn] [get_bd_pins ddr4_0/c0_ddr4_aresetn] [get_bd_pins rst_clk_wiz_1_100M/peripheral_aresetn] [get_bd_pins timepix3_command_out_0/s00_axi_aresetn] [get_bd_pins timepix_shutter_0/s00_axi_aresetn] [get_bd_pins xxv_ethernet_0/s_axi_aresetn_0]
  connect_bd_net -net rst_clk_wiz_1_100M_peripheral_reset [get_bd_pins rst_clk_wiz_1_100M/peripheral_reset] [get_bd_pins xxv_ethernet_0/gtwiz_reset_rx_datapath_0] [get_bd_pins xxv_ethernet_0/gtwiz_reset_tx_datapath_0] [get_bd_pins xxv_ethernet_0/qpllreset_in_0] [get_bd_pins xxv_ethernet_0/rx_reset_0] [get_bd_pins xxv_ethernet_0/sys_reset] [get_bd_pins xxv_ethernet_0/tx_reset_0]
  connect_bd_net -net rst_ddr4_0_100M_peripheral_aresetn [get_bd_pins TP3X4_datarx_0/s00_axi_aresetn] [get_bd_pins TP3X4_datarx_1/s00_axi_aresetn] [get_bd_pins TP3X4_datarx_2/s00_axi_aresetn] [get_bd_pins TP3X4_datarx_3/s00_axi_aresetn] [get_bd_pins axi_fifo_mm_s_1/s_axi_aresetn] [get_bd_pins axi_gpio_0/s_axi_aresetn] [get_bd_pins axi_intc_0/s_axi_aresetn] [get_bd_pins axi_quad_spi_0/s_axi_aresetn] [get_bd_pins axi_timer_0/s_axi_aresetn] [get_bd_pins axi_uartlite_0/s_axi_aresetn] [get_bd_pins axis_dwidth_converter_0/aresetn] [get_bd_pins cc_fifo_2/s_aresetn] [get_bd_pins clk_wiz_0/resetn] [get_bd_pins rst_clk_wiz_1_100M/interconnect_aresetn] [get_bd_pins system_management_wiz_0/s_axi_aresetn]
  connect_bd_net -net slice_2_1_a_Dout [get_bd_pins slice_2_1_a/Dout] [get_bd_pins xlconcat_2/In0]
  connect_bd_net -net slice_2_1_b_Dout [get_bd_pins slice_2_1_b/Dout] [get_bd_pins xlconcat_2/In1]
  connect_bd_net -net timepix3_command_out_0_data_enable_out [get_bd_pins command_mux_0/enable] [get_bd_pins testpoint_concat/In1] [get_bd_pins timepix3_command_out_0/data_enable_out]
  connect_bd_net -net timepix3_command_out_0_refclk_40 [get_bd_pins obuf_refclk/OBUF_IN] [get_bd_pins timepix3_command_out_0/refclk_40]
  connect_bd_net -net timepix3_command_out_0_ser_clk_out [get_bd_pins obuf_serclk/OBUF_IN] [get_bd_pins timepix3_command_out_0/ser_clk_out]
  connect_bd_net -net timepix3_command_out_0_serial_data_out [get_bd_pins command_mux_0/ser_data] [get_bd_pins testpoint_concat/In0] [get_bd_pins timepix3_command_out_0/serial_data_out]
  connect_bd_net -net timepix_shutter_0_shutter [get_bd_pins TP3X4_datarx_0/shutter] [get_bd_pins TP3X4_datarx_1/shutter] [get_bd_pins TP3X4_datarx_2/shutter] [get_bd_pins TP3X4_datarx_3/shutter] [get_bd_pins obuf_shutter/OBUF_IN] [get_bd_pins testpoint_concat/In2] [get_bd_pins timepix3_command_out_0/hw_trig46] [get_bd_pins timepix_shutter_0/shutter] [get_bd_pins xlconcat_5/In0]
  connect_bd_net -net timepix_shutter_0_trigger_out [get_bd_pins timepix3_command_out_0/hw_trig44] [get_bd_pins timepix_shutter_0/trigger_out]
  connect_bd_net -net timetag_0_1 [get_bd_ports timetag] [get_bd_pins TP3X4_datarx_0/timetag] [get_bd_pins TP3X4_datarx_1/timetag] [get_bd_pins TP3X4_datarx_2/timetag] [get_bd_pins TP3X4_datarx_3/timetag]
  connect_bd_net -net util_ds_buf_0_BUFG_O [get_bd_pins TP3X4_datarx_3/data_clk] [get_bd_pins bufg_0/BUFG_O]
  connect_bd_net -net util_reduced_logic_0_Res [get_bd_pins axis_switch_0/aresetn] [get_bd_pins core_buffer_0/s_aresetn] [get_bd_pins core_buffer_1/s_aresetn] [get_bd_pins core_buffer_2/s_aresetn] [get_bd_pins core_buffer_3/s_aresetn] [get_bd_pins inverter/Res] [get_bd_pins transmit_fifo/s_aresetn]
  connect_bd_net -net xlconcat_0_dout [get_bd_pins inverter/Op1] [get_bd_pins xlconcat_0/dout]
  connect_bd_net -net xlconcat_2_dout [get_bd_ports testpoints] [get_bd_pins xlconcat_2/dout]
  connect_bd_net -net xlconcat_4_dout [get_bd_pins xlconcat_2/In2] [get_bd_pins xlconcat_4/dout]
  connect_bd_net -net xlconcat_5_dout [get_bd_pins axi_intc_0/intr] [get_bd_pins xlconcat_5/dout]
  connect_bd_net -net xlconcat_6_dout [get_bd_pins util_reduced_logic_0/Op1] [get_bd_pins xlconcat_6/dout]
  connect_bd_net -net xlconstant_0_dout [get_bd_ports mgt_clk_sel] [get_bd_pins xlconstant_0/dout]
  connect_bd_net -net xlconstant_2_dout [get_bd_pins xlconstant_2/dout] [get_bd_pins xxv_ethernet_0/rxoutclksel_in_0] [get_bd_pins xxv_ethernet_0/txoutclksel_in_0]
  connect_bd_net -net xlconstant_3_dout [get_bd_ports J35] [get_bd_pins xlconstant_3/dout]
  connect_bd_net -net xlslice_0_Dout [get_bd_pins gpio_slice_0/Dout] [get_bd_pins obuf_asic_rst/OBUF_IN]
  connect_bd_net -net xlslice_0_Dout1 [get_bd_pins xlconcat_4/In1] [get_bd_pins xlslice_0/Dout]
  connect_bd_net -net xlslice_23_16_Dout [get_bd_pins TP3X4_datarx_2/pairmask] [get_bd_pins xlslice_23_16/Dout]
  connect_bd_net -net xlslice_23_17_Dout [get_bd_pins TP3X4_datarx_3/pairmask] [get_bd_pins xlslice_31_24/Dout]
  connect_bd_net -net xlslice_7_0_Dout [get_bd_pins TP3X4_datarx_0/pairmask] [get_bd_pins xlslice_7_0/Dout]
  connect_bd_net -net xlslice_7_1_Dout [get_bd_pins TP3X4_datarx_1/pairmask] [get_bd_pins xlslice_15_8/Dout]
  connect_bd_net -net xxv_ethernet_0_rx_clk_out_0 [get_bd_pins cc_fifo_3/s_aclk] [get_bd_pins xxv_ethernet_0/rx_clk_out_0] [get_bd_pins xxv_ethernet_0/rx_core_clk_0]
  connect_bd_net -net xxv_ethernet_0_tx_clk_out_1 [get_bd_pins TP3X4_datarx_0/axis_clk] [get_bd_pins TP3X4_datarx_1/axis_clk] [get_bd_pins TP3X4_datarx_2/axis_clk] [get_bd_pins TP3X4_datarx_3/axis_clk] [get_bd_pins axis_switch_0/aclk] [get_bd_pins cc_fifo_2/m_aclk] [get_bd_pins core_buffer_0/s_aclk] [get_bd_pins core_buffer_1/s_aclk] [get_bd_pins core_buffer_2/s_aclk] [get_bd_pins core_buffer_3/s_aclk] [get_bd_pins transmit_fifo/s_aclk] [get_bd_pins xxv_ethernet_0/tx_clk_out_0]
  connect_bd_net -net xxv_ethernet_0_user_tx_reset_0 [get_bd_pins xlconcat_0/In0] [get_bd_pins xxv_ethernet_0/user_tx_reset_0]

  # Create address segments
  assign_bd_address -offset 0x44A40000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs TP3X4_datarx_0/s00_axi/reg0] -force
  assign_bd_address -offset 0x44A40000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs TP3X4_datarx_0/s00_axi/reg0] -force
  assign_bd_address -offset 0x44A60000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs TP3X4_datarx_1/s00_axi/reg0] -force
  assign_bd_address -offset 0x44A60000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs TP3X4_datarx_1/s00_axi/reg0] -force
  assign_bd_address -offset 0x44AA0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs TP3X4_datarx_2/s00_axi/reg0] -force
  assign_bd_address -offset 0x44AA0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs TP3X4_datarx_2/s00_axi/reg0] -force
  assign_bd_address -offset 0x44A30000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs TP3X4_datarx_3/s00_axi/reg0] -force
  assign_bd_address -offset 0x44A30000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs TP3X4_datarx_3/s00_axi/reg0] -force
  assign_bd_address -offset 0x44A50000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_fifo_mm_s_1/S_AXI/Mem0] -force
  assign_bd_address -offset 0x44A50000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs axi_fifo_mm_s_1/S_AXI/Mem0] -force
  assign_bd_address -offset 0x40000000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_gpio_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x40000000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs axi_gpio_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x41200000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_intc_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x41200000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs axi_intc_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x44A80000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_quad_spi_0/AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44A80000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs axi_quad_spi_0/AXI_LITE/Reg] -force
  assign_bd_address -offset 0x41C00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_timer_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x41C00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs axi_timer_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x40600000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_uartlite_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x40600000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs axi_uartlite_0/S_AXI/Reg] -force
  assign_bd_address -offset 0x80000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs ddr4_0/C0_DDR4_MEMORY_MAP/C0_DDR4_ADDRESS_BLOCK] -force
  assign_bd_address -offset 0x80000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs ddr4_0/C0_DDR4_MEMORY_MAP/C0_DDR4_ADDRESS_BLOCK] -force
  assign_bd_address -offset 0x00000000 -range 0x00020000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs microblaze_0_local_memory/dlmb_bram_if_cntlr/SLMB/Mem] -force
  assign_bd_address -offset 0x00000000 -range 0x00020000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs microblaze_0_local_memory/ilmb_bram_if_cntlr/SLMB/Mem] -force
  assign_bd_address -offset 0x44A90000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs system_management_wiz_0/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44A90000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs system_management_wiz_0/S_AXI_LITE/Reg] -force
  assign_bd_address -offset 0x44A00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs timepix3_command_out_0/S00_AXI/S00_AXI_reg] -force
  assign_bd_address -offset 0x44A00000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs timepix3_command_out_0/S00_AXI/S00_AXI_reg] -force
  assign_bd_address -offset 0x44A10000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs timepix_shutter_0/S00_AXI/S00_AXI_reg] -force
  assign_bd_address -offset 0x44A10000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs timepix_shutter_0/S00_AXI/S00_AXI_reg] -force
  assign_bd_address -offset 0x44A20000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs xxv_ethernet_0/s_axi_0/Reg] -force
  assign_bd_address -offset 0x44A20000 -range 0x00010000 -target_address_space [get_bd_addr_spaces microblaze_0/Instruction] [get_bd_addr_segs xxv_ethernet_0/s_axi_0/Reg] -force


  # Restore current instance
  current_bd_instance $oldCurInst

  validate_bd_design
  save_bd_design
}
# End of create_root_design()


##################################################################
# MAIN FLOW
##################################################################

create_root_design ""


