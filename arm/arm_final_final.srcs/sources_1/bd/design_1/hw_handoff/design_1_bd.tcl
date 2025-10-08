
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
set scripts_vivado_version 2018.3
set current_vivado_version [version -short]

if { [string first $scripts_vivado_version $current_vivado_version] == -1 } {
   puts ""
   catch {common::send_msg_id "BD_TCL-109" "ERROR" "This script was generated using Vivado <$scripts_vivado_version> and is being run in <$current_vivado_version> of Vivado. Please run the script in Vivado <$scripts_vivado_version> then open the design in Vivado <$current_vivado_version>. Upgrade the design by running \"Tools => Report => Report IP Status...\", then run write_bd_tcl to create an updated script."}

   return 1
}

################################################################
# START
################################################################

# To test this script, run the following commands from Vivado Tcl console:
# source design_1_script.tcl


# The design that will be created by this Tcl script contains the following 
# module references:
# EXE_Stage, EXE_Stage_Reg, ForwardingUnit, HazardUnit, ID_Stage, ID_Stage_Reg, IF_Stage, IF_Stage_Reg, MEM_Stage_Reg, StatusRegister, WB_Stage, debouncer

# Please add the sources of those modules before sourcing this Tcl script.

# If there is no project opened, this script will create a
# project, but make sure you do not have an existing project
# <./myproj/project_1.xpr> in the current working folder.

set list_projs [get_projects -quiet]
if { $list_projs eq "" } {
   create_project project_1 myproj -part xc7z010clg400-1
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
      common::send_msg_id "BD_TCL-001" "INFO" "Changing value of <design_name> from <$design_name> to <$cur_design> since current design is empty."
      set design_name [get_property NAME $cur_design]
   }
   common::send_msg_id "BD_TCL-002" "INFO" "Constructing design in IPI design <$cur_design>..."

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

   common::send_msg_id "BD_TCL-003" "INFO" "Currently there is no design <$design_name> in project, so creating one..."

   create_bd_design $design_name

   common::send_msg_id "BD_TCL-004" "INFO" "Making design <$design_name> as current_bd_design."
   current_bd_design $design_name

}

common::send_msg_id "BD_TCL-005" "INFO" "Currently the variable <design_name> is equal to \"$design_name\"."

if { $nRet != 0 } {
   catch {common::send_msg_id "BD_TCL-114" "ERROR" $errMsg}
   return $nRet
}

##################################################################
# DESIGN PROCs
##################################################################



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
     catch {common::send_msg_id "BD_TCL-100" "ERROR" "Unable to find parent cell <$parentCell>!"}
     return
  }

  # Make sure parentObj is hier blk
  set parentType [get_property TYPE $parentObj]
  if { $parentType ne "hier" } {
     catch {common::send_msg_id "BD_TCL-101" "ERROR" "Parent <$parentObj> has TYPE = <$parentType>. Expected to be <hier>."}
     return
  }

  # Save current instance; Restore later
  set oldCurInst [current_bd_instance .]

  # Set parent object as current
  current_bd_instance $parentObj


  # Create interface ports

  # Create ports
  set clk_0 [ create_bd_port -dir I -from 0 -to 0 -type clk clk_0 ]
  set rst_0 [ create_bd_port -dir I -from 0 -to 0 -type rst rst_0 ]

  # Create instance: EXE_Stage_0, and set properties
  set block_name EXE_Stage
  set block_cell_name EXE_Stage_0
  if { [catch {set EXE_Stage_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $EXE_Stage_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: EXE_Stage_Reg_0, and set properties
  set block_name EXE_Stage_Reg
  set block_cell_name EXE_Stage_Reg_0
  if { [catch {set EXE_Stage_Reg_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $EXE_Stage_Reg_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ForwardingUnit_0, and set properties
  set block_name ForwardingUnit
  set block_cell_name ForwardingUnit_0
  if { [catch {set ForwardingUnit_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ForwardingUnit_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: HazardUnit_0, and set properties
  set block_name HazardUnit
  set block_cell_name HazardUnit_0
  if { [catch {set HazardUnit_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $HazardUnit_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ID_Stage_0, and set properties
  set block_name ID_Stage
  set block_cell_name ID_Stage_0
  if { [catch {set ID_Stage_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ID_Stage_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: ID_Stage_Reg_0, and set properties
  set block_name ID_Stage_Reg
  set block_cell_name ID_Stage_Reg_0
  if { [catch {set ID_Stage_Reg_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $ID_Stage_Reg_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: IF_Stage_0, and set properties
  set block_name IF_Stage
  set block_cell_name IF_Stage_0
  if { [catch {set IF_Stage_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $IF_Stage_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: IF_Stage_Reg_0, and set properties
  set block_name IF_Stage_Reg
  set block_cell_name IF_Stage_Reg_0
  if { [catch {set IF_Stage_Reg_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $IF_Stage_Reg_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: MEM_Stage_Reg_0, and set properties
  set block_name MEM_Stage_Reg
  set block_cell_name MEM_Stage_Reg_0
  if { [catch {set MEM_Stage_Reg_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $MEM_Stage_Reg_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: StatusRegister_0, and set properties
  set block_name StatusRegister
  set block_cell_name StatusRegister_0
  if { [catch {set StatusRegister_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $StatusRegister_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: WB_Stage_0, and set properties
  set block_name WB_Stage
  set block_cell_name WB_Stage_0
  if { [catch {set WB_Stage_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $WB_Stage_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: debouncer_0, and set properties
  set block_name debouncer
  set block_cell_name debouncer_0
  if { [catch {set debouncer_0 [create_bd_cell -type module -reference $block_name $block_cell_name] } errmsg] } {
     catch {common::send_msg_id "BD_TCL-105" "ERROR" "Unable to add referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   } elseif { $debouncer_0 eq "" } {
     catch {common::send_msg_id "BD_TCL-106" "ERROR" "Unable to referenced block <$block_name>. Please add the files for ${block_name}'s definition into the project."}
     return 1
   }
  
  # Create instance: dist_mem_gen_0, and set properties
  set dist_mem_gen_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:dist_mem_gen:8.0 dist_mem_gen_0 ]
  set_property -dict [ list \
   CONFIG.coefficient_file {../../../../../../output_ultimate.coe} \
   CONFIG.data_width {32} \
   CONFIG.depth {8192} \
   CONFIG.memory_type {rom} \
 ] $dist_mem_gen_0

  # Create instance: dist_mem_gen_2, and set properties
  set dist_mem_gen_2 [ create_bd_cell -type ip -vlnv xilinx.com:ip:dist_mem_gen:8.0 dist_mem_gen_2 ]
  set_property -dict [ list \
   CONFIG.data_width {32} \
   CONFIG.depth {8192} \
 ] $dist_mem_gen_2

  # Create instance: ila_0, and set properties
  set ila_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:ila:6.2 ila_0 ]
  set_property -dict [ list \
   CONFIG.C_ENABLE_ILA_AXI_MON {false} \
   CONFIG.C_MONITOR_TYPE {Native} \
   CONFIG.C_NUM_OF_PROBES {8} \
   CONFIG.C_PROBE0_TYPE {1} \
   CONFIG.C_PROBE0_WIDTH {32} \
   CONFIG.C_PROBE1_TYPE {1} \
   CONFIG.C_PROBE1_WIDTH {32} \
   CONFIG.C_PROBE2_TYPE {1} \
   CONFIG.C_PROBE2_WIDTH {32} \
   CONFIG.C_PROBE3_TYPE {1} \
   CONFIG.C_PROBE3_WIDTH {32} \
   CONFIG.C_PROBE4_TYPE {1} \
   CONFIG.C_PROBE4_WIDTH {32} \
   CONFIG.C_PROBE5_TYPE {1} \
   CONFIG.C_PROBE5_WIDTH {32} \
   CONFIG.C_PROBE6_TYPE {1} \
   CONFIG.C_PROBE7_TYPE {2} \
 ] $ila_0

  # Create instance: vio_0, and set properties
  set vio_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:vio:3.0 vio_0 ]
  set_property -dict [ list \
   CONFIG.C_EN_PROBE_IN_ACTIVITY {0} \
   CONFIG.C_NUM_PROBE_IN {0} \
 ] $vio_0

  # Create instance: xlconstant_0, and set properties
  set xlconstant_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_0 ]
  set_property -dict [ list \
   CONFIG.CONST_VAL {0} \
 ] $xlconstant_0

  # Create instance: xlconstant_1, and set properties
  set xlconstant_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 xlconstant_1 ]

  # Create instance: xlslice_0, and set properties
  set xlslice_0 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_0 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {12} \
   CONFIG.DOUT_WIDTH {13} \
 ] $xlslice_0

  # Create instance: xlslice_1, and set properties
  set xlslice_1 [ create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 xlslice_1 ]
  set_property -dict [ list \
   CONFIG.DIN_FROM {12} \
   CONFIG.DOUT_WIDTH {13} \
 ] $xlslice_1

  # Create port connections
  connect_bd_net -net EXE_Stage_0_ALU_ResOut [get_bd_pins EXE_Stage_0/ALU_ResOut] [get_bd_pins EXE_Stage_Reg_0/ALU_ResIn]
  connect_bd_net -net EXE_Stage_0_branchAddressOut [get_bd_pins EXE_Stage_0/branchAddressOut] [get_bd_pins IF_Stage_0/branchAddressIn]
  connect_bd_net -net EXE_Stage_0_statusOut [get_bd_pins EXE_Stage_0/statusOut] [get_bd_pins StatusRegister_0/statIn]
  connect_bd_net -net EXE_Stage_Reg_0_ALU_ResOut [get_bd_pins EXE_Stage_0/ALU_ResIn] [get_bd_pins EXE_Stage_Reg_0/ALU_ResOut] [get_bd_pins MEM_Stage_Reg_0/ALU_ResIn] [get_bd_pins xlslice_1/Din]
  connect_bd_net -net EXE_Stage_Reg_0_DestOut [get_bd_pins EXE_Stage_Reg_0/DestOut] [get_bd_pins ForwardingUnit_0/MEM_MEMR_DestIn] [get_bd_pins HazardUnit_0/MEM_DestIn] [get_bd_pins MEM_Stage_Reg_0/DestIn]
  connect_bd_net -net EXE_Stage_Reg_0_MEM_R_ENOut [get_bd_pins EXE_Stage_Reg_0/MEM_R_ENOut] [get_bd_pins MEM_Stage_Reg_0/MEM_R_ENIn]
  connect_bd_net -net EXE_Stage_Reg_0_MEM_W_ENOut [get_bd_pins EXE_Stage_Reg_0/MEM_W_ENOut] [get_bd_pins dist_mem_gen_2/we]
  connect_bd_net -net EXE_Stage_Reg_0_Val_RmOut [get_bd_pins EXE_Stage_Reg_0/Val_RmOut] [get_bd_pins dist_mem_gen_2/d]
  connect_bd_net -net EXE_Stage_Reg_0_WB_ENOut [get_bd_pins EXE_Stage_Reg_0/WB_ENOut] [get_bd_pins ForwardingUnit_0/MEM_MEMR_WB_ENIn] [get_bd_pins HazardUnit_0/MEM_WB_ENIn] [get_bd_pins MEM_Stage_Reg_0/WB_ENIn]
  connect_bd_net -net ForwardingUnit_0_selSrc1Out [get_bd_pins EXE_Stage_0/selSrc1In] [get_bd_pins ForwardingUnit_0/selSrc1Out]
  connect_bd_net -net ForwardingUnit_0_selSrc2Out [get_bd_pins EXE_Stage_0/selSrc2In] [get_bd_pins ForwardingUnit_0/selSrc2Out]
  connect_bd_net -net ID_Stage_0_BOut [get_bd_pins ID_Stage_0/BOut] [get_bd_pins ID_Stage_Reg_0/BIn]
  connect_bd_net -net ID_Stage_0_DestOut [get_bd_pins ID_Stage_0/DestOut] [get_bd_pins ID_Stage_Reg_0/DestIn]
  connect_bd_net -net ID_Stage_0_EXE_CMDOut [get_bd_pins ID_Stage_0/EXE_CMDOut] [get_bd_pins ID_Stage_Reg_0/EXE_CMDIn]
  connect_bd_net -net ID_Stage_0_IOut [get_bd_pins ID_Stage_0/IOut] [get_bd_pins ID_Stage_Reg_0/IIn]
  connect_bd_net -net ID_Stage_0_Imm24Out [get_bd_pins ID_Stage_0/Imm24Out] [get_bd_pins ID_Stage_Reg_0/Imm24In]
  connect_bd_net -net ID_Stage_0_MEM_R_ENOut [get_bd_pins ID_Stage_0/MEM_R_ENOut] [get_bd_pins ID_Stage_Reg_0/MEM_R_ENIn]
  connect_bd_net -net ID_Stage_0_MEM_W_ENOut [get_bd_pins ID_Stage_0/MEM_W_ENOut] [get_bd_pins ID_Stage_Reg_0/MEM_W_ENIn]
  connect_bd_net -net ID_Stage_0_SOut [get_bd_pins ID_Stage_0/SOut] [get_bd_pins ID_Stage_Reg_0/SIn]
  connect_bd_net -net ID_Stage_0_TwoSrcOut [get_bd_pins HazardUnit_0/TwoSrcIn] [get_bd_pins ID_Stage_0/TwoSrcOut]
  connect_bd_net -net ID_Stage_0_Val_RmOut [get_bd_pins ID_Stage_0/Val_RmOut] [get_bd_pins ID_Stage_Reg_0/Val_RmIn]
  connect_bd_net -net ID_Stage_0_Val_RnOut [get_bd_pins ID_Stage_0/Val_RnOut] [get_bd_pins ID_Stage_Reg_0/Val_RnIn]
  connect_bd_net -net ID_Stage_0_WB_ENOut [get_bd_pins ID_Stage_0/WB_ENOut] [get_bd_pins ID_Stage_Reg_0/WB_ENIn]
  connect_bd_net -net ID_Stage_0_r0 [get_bd_pins ID_Stage_0/r0] [get_bd_pins ila_0/probe0]
  connect_bd_net -net ID_Stage_0_r1 [get_bd_pins ID_Stage_0/r1] [get_bd_pins ila_0/probe1]
  connect_bd_net -net ID_Stage_0_r2 [get_bd_pins ID_Stage_0/r2] [get_bd_pins ila_0/probe2]
  connect_bd_net -net ID_Stage_0_r3 [get_bd_pins ID_Stage_0/r3] [get_bd_pins ila_0/probe3]
  connect_bd_net -net ID_Stage_0_r4 [get_bd_pins ID_Stage_0/r4] [get_bd_pins ila_0/probe4]
  connect_bd_net -net ID_Stage_0_r5 [get_bd_pins ID_Stage_0/r5] [get_bd_pins ila_0/probe5]
  connect_bd_net -net ID_Stage_0_r6 [get_bd_pins ID_Stage_0/r6] [get_bd_pins ila_0/probe6]
  connect_bd_net -net ID_Stage_0_regfileInp1Out [get_bd_pins HazardUnit_0/Src1In] [get_bd_pins ID_Stage_0/regfileInp1Out] [get_bd_pins ID_Stage_Reg_0/src1In]
  connect_bd_net -net ID_Stage_0_regfileInp2Out [get_bd_pins HazardUnit_0/Src2In] [get_bd_pins ID_Stage_0/regfileInp2Out] [get_bd_pins ID_Stage_Reg_0/src2In]
  connect_bd_net -net ID_Stage_0_shiftOperandOut [get_bd_pins ID_Stage_0/shiftOperandOut] [get_bd_pins ID_Stage_Reg_0/shiftOperandIn]
  connect_bd_net -net ID_Stage_Reg_0_BOut [get_bd_pins ID_Stage_Reg_0/BOut] [get_bd_pins ID_Stage_Reg_0/clr] [get_bd_pins IF_Stage_0/branchTakenIn] [get_bd_pins IF_Stage_Reg_0/clr]
  connect_bd_net -net ID_Stage_Reg_0_DestOut [get_bd_pins EXE_Stage_Reg_0/DestIn] [get_bd_pins HazardUnit_0/EXE_DestIn] [get_bd_pins ID_Stage_Reg_0/DestOut]
  connect_bd_net -net ID_Stage_Reg_0_EXE_CMDOut [get_bd_pins EXE_Stage_0/EXE_CMDIn] [get_bd_pins ID_Stage_Reg_0/EXE_CMDOut]
  connect_bd_net -net ID_Stage_Reg_0_IOut [get_bd_pins EXE_Stage_0/IIn] [get_bd_pins ID_Stage_Reg_0/IOut]
  connect_bd_net -net ID_Stage_Reg_0_Imm24Out [get_bd_pins EXE_Stage_0/Imm24In] [get_bd_pins ID_Stage_Reg_0/Imm24Out]
  connect_bd_net -net ID_Stage_Reg_0_MEM_R_ENOut [get_bd_pins EXE_Stage_0/MEM_R_ENIn] [get_bd_pins EXE_Stage_Reg_0/MEM_R_ENIn] [get_bd_pins HazardUnit_0/MEM_R_ENIn] [get_bd_pins ID_Stage_Reg_0/MEM_R_ENOut]
  connect_bd_net -net ID_Stage_Reg_0_MEM_W_ENOut [get_bd_pins EXE_Stage_0/MEM_W_ENIn] [get_bd_pins EXE_Stage_Reg_0/MEM_W_ENIn] [get_bd_pins ID_Stage_Reg_0/MEM_W_ENOut]
  connect_bd_net -net ID_Stage_Reg_0_PCOut [get_bd_pins EXE_Stage_0/PCIn] [get_bd_pins ID_Stage_Reg_0/PCOut]
  connect_bd_net -net ID_Stage_Reg_0_SOut [get_bd_pins ID_Stage_Reg_0/SOut] [get_bd_pins StatusRegister_0/en]
  connect_bd_net -net ID_Stage_Reg_0_Val_RmOut [get_bd_pins EXE_Stage_0/Val_RmIn] [get_bd_pins EXE_Stage_Reg_0/Val_RmIn] [get_bd_pins ID_Stage_Reg_0/Val_RmOut]
  connect_bd_net -net ID_Stage_Reg_0_Val_RnOut [get_bd_pins EXE_Stage_0/Val_RnIn] [get_bd_pins ID_Stage_Reg_0/Val_RnOut]
  connect_bd_net -net ID_Stage_Reg_0_WB_ENOut [get_bd_pins EXE_Stage_Reg_0/WB_ENIn] [get_bd_pins HazardUnit_0/EXE_WB_ENIn] [get_bd_pins ID_Stage_Reg_0/WB_ENOut]
  connect_bd_net -net ID_Stage_Reg_0_shiftOperandOut [get_bd_pins EXE_Stage_0/shiftOperandIn] [get_bd_pins ID_Stage_Reg_0/shiftOperandOut]
  connect_bd_net -net ID_Stage_Reg_0_src1Out [get_bd_pins ForwardingUnit_0/src1In] [get_bd_pins ID_Stage_Reg_0/src1Out]
  connect_bd_net -net ID_Stage_Reg_0_src2Out [get_bd_pins ForwardingUnit_0/src2In] [get_bd_pins ID_Stage_Reg_0/src2Out]
  connect_bd_net -net ID_Stage_Reg_0_statusOut [get_bd_pins EXE_Stage_0/statusIn] [get_bd_pins ID_Stage_Reg_0/statusOut]
  connect_bd_net -net IF_Stage_0_AdderOut [get_bd_pins IF_Stage_0/AdderOut] [get_bd_pins IF_Stage_Reg_0/PCIn]
  connect_bd_net -net IF_Stage_0_PCOut [get_bd_pins IF_Stage_0/PCOut] [get_bd_pins xlslice_0/Din]
  connect_bd_net -net IF_Stage_Reg_0_PCOut [get_bd_pins ID_Stage_Reg_0/PCIn] [get_bd_pins IF_Stage_Reg_0/PCOut]
  connect_bd_net -net IF_Stage_Reg_0_instrOut [get_bd_pins ID_Stage_0/instructionIn] [get_bd_pins IF_Stage_Reg_0/instrOut]
  connect_bd_net -net MEM_Stage_Reg_0_ALU_ResOut [get_bd_pins MEM_Stage_Reg_0/ALU_ResOut] [get_bd_pins WB_Stage_0/ALU_ResIn]
  connect_bd_net -net MEM_Stage_Reg_0_DataMemoryOut [get_bd_pins MEM_Stage_Reg_0/DataMemoryOut] [get_bd_pins WB_Stage_0/DataMemoryIn]
  connect_bd_net -net MEM_Stage_Reg_0_DestOut [get_bd_pins ForwardingUnit_0/WB_ID_WB_DestIn] [get_bd_pins MEM_Stage_Reg_0/DestOut] [get_bd_pins WB_Stage_0/WB_DestIn]
  connect_bd_net -net MEM_Stage_Reg_0_MEM_R_ENOut [get_bd_pins MEM_Stage_Reg_0/MEM_R_ENOut] [get_bd_pins WB_Stage_0/MEM_R_ENIn]
  connect_bd_net -net MEM_Stage_Reg_0_WB_ENOut [get_bd_pins ForwardingUnit_0/WB_ID_WB_ENIn] [get_bd_pins MEM_Stage_Reg_0/WB_ENOut] [get_bd_pins WB_Stage_0/WB_ENIn]
  connect_bd_net -net Net [get_bd_pins EXE_Stage_Reg_0/clr] [get_bd_pins MEM_Stage_Reg_0/clr] [get_bd_pins xlconstant_0/dout]
  connect_bd_net -net Net1 [get_bd_pins HazardUnit_0/HazardOut] [get_bd_pins ID_Stage_0/HazardIn] [get_bd_pins IF_Stage_0/freeze] [get_bd_pins IF_Stage_Reg_0/en]
  connect_bd_net -net Net2 [get_bd_pins ID_Stage_0/statusIn] [get_bd_pins ID_Stage_Reg_0/statusIn] [get_bd_pins StatusRegister_0/statOut]
  connect_bd_net -net WB_Stage_0_WB_DestOut [get_bd_pins ID_Stage_0/WB_DestIn] [get_bd_pins WB_Stage_0/WB_DestOut]
  connect_bd_net -net WB_Stage_0_WB_ENOut [get_bd_pins ID_Stage_0/WB_ENIn] [get_bd_pins WB_Stage_0/WB_ENOut]
  connect_bd_net -net WB_Stage_0_WB_ValueOut [get_bd_pins EXE_Stage_0/WB_ValueIn] [get_bd_pins ID_Stage_0/WB_ValueIn] [get_bd_pins WB_Stage_0/WB_ValueOut]
  connect_bd_net -net clk_0_2 [get_bd_ports clk_0] [get_bd_pins EXE_Stage_0/clk] [get_bd_pins EXE_Stage_Reg_0/clk] [get_bd_pins ID_Stage_0/clk] [get_bd_pins ID_Stage_Reg_0/clk] [get_bd_pins IF_Stage_0/clk] [get_bd_pins IF_Stage_Reg_0/clk] [get_bd_pins MEM_Stage_Reg_0/clk] [get_bd_pins StatusRegister_0/clk] [get_bd_pins WB_Stage_0/clk] [get_bd_pins debouncer_0/CLK_I] [get_bd_pins dist_mem_gen_2/clk] [get_bd_pins ila_0/clk] [get_bd_pins vio_0/clk]
  connect_bd_net -net dist_mem_gen_0_spo [get_bd_pins IF_Stage_Reg_0/instrIn] [get_bd_pins dist_mem_gen_0/spo]
  connect_bd_net -net dist_mem_gen_2_spo [get_bd_pins MEM_Stage_Reg_0/DataMemoryIn] [get_bd_pins dist_mem_gen_2/spo]
  connect_bd_net -net rst_0_2 [get_bd_ports rst_0] [get_bd_pins EXE_Stage_0/rst] [get_bd_pins EXE_Stage_Reg_0/rst] [get_bd_pins ID_Stage_0/rst] [get_bd_pins ID_Stage_Reg_0/rst] [get_bd_pins IF_Stage_0/rst] [get_bd_pins IF_Stage_Reg_0/rst] [get_bd_pins MEM_Stage_Reg_0/rst] [get_bd_pins StatusRegister_0/rst] [get_bd_pins WB_Stage_0/rst] [get_bd_pins debouncer_0/SIGNAL_I] [get_bd_pins ila_0/probe7]
  connect_bd_net -net xlconstant_1_dout [get_bd_pins ForwardingUnit_0/forwardEnIn] [get_bd_pins HazardUnit_0/forwardENIn] [get_bd_pins xlconstant_1/dout]
  connect_bd_net -net xlslice_0_Dout [get_bd_pins dist_mem_gen_0/a] [get_bd_pins xlslice_0/Dout]
  connect_bd_net -net xlslice_1_Dout [get_bd_pins dist_mem_gen_2/a] [get_bd_pins xlslice_1/Dout]

  # Create address segments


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


