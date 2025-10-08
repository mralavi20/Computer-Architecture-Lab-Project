//Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
//Date        : Fri Jun  6 21:56:58 2025
//Host        : LAPTOP-6OTSTSBM running 64-bit major release  (build 9200)
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=20,numReposBlks=20,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=12,numPkgbdBlks=0,bdsource=USER,da_clkrst_cnt=1,synth_mode=Global}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_0,
    rst_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET rst_0, CLK_DOMAIN design_1_clk_0, FREQ_HZ 100000000, INSERT_VIP 0, PHASE 0.000" *) input [0:0]clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input [0:0]rst_0;

  wire [31:0]EXE_Stage_0_ALU_ResOut;
  wire [31:0]EXE_Stage_0_branchAddressOut;
  wire [3:0]EXE_Stage_0_statusOut;
  wire [31:0]EXE_Stage_Reg_0_ALU_ResOut;
  wire [3:0]EXE_Stage_Reg_0_DestOut;
  wire [0:0]EXE_Stage_Reg_0_MEM_R_ENOut;
  wire [0:0]EXE_Stage_Reg_0_MEM_W_ENOut;
  wire [31:0]EXE_Stage_Reg_0_Val_RmOut;
  wire [0:0]EXE_Stage_Reg_0_WB_ENOut;
  wire [1:0]ForwardingUnit_0_selSrc1Out;
  wire [1:0]ForwardingUnit_0_selSrc2Out;
  wire ID_Stage_0_BOut;
  wire [3:0]ID_Stage_0_DestOut;
  wire [3:0]ID_Stage_0_EXE_CMDOut;
  wire ID_Stage_0_IOut;
  wire [23:0]ID_Stage_0_Imm24Out;
  wire ID_Stage_0_MEM_R_ENOut;
  wire ID_Stage_0_MEM_W_ENOut;
  wire ID_Stage_0_SOut;
  wire ID_Stage_0_TwoSrcOut;
  wire [31:0]ID_Stage_0_Val_RmOut;
  wire [31:0]ID_Stage_0_Val_RnOut;
  wire ID_Stage_0_WB_ENOut;
  wire [31:0]ID_Stage_0_r0;
  wire [31:0]ID_Stage_0_r1;
  wire [31:0]ID_Stage_0_r2;
  wire [31:0]ID_Stage_0_r3;
  wire [31:0]ID_Stage_0_r4;
  wire [31:0]ID_Stage_0_r5;
  wire [31:0]ID_Stage_0_r6;
  wire [3:0]ID_Stage_0_regfileInp1Out;
  wire [3:0]ID_Stage_0_regfileInp2Out;
  wire [11:0]ID_Stage_0_shiftOperandOut;
  wire [0:0]ID_Stage_Reg_0_BOut;
  wire [3:0]ID_Stage_Reg_0_DestOut;
  wire [3:0]ID_Stage_Reg_0_EXE_CMDOut;
  wire [0:0]ID_Stage_Reg_0_IOut;
  wire [23:0]ID_Stage_Reg_0_Imm24Out;
  wire [0:0]ID_Stage_Reg_0_MEM_R_ENOut;
  wire [0:0]ID_Stage_Reg_0_MEM_W_ENOut;
  wire [31:0]ID_Stage_Reg_0_PCOut;
  wire [0:0]ID_Stage_Reg_0_SOut;
  wire [31:0]ID_Stage_Reg_0_Val_RmOut;
  wire [31:0]ID_Stage_Reg_0_Val_RnOut;
  wire [0:0]ID_Stage_Reg_0_WB_ENOut;
  wire [11:0]ID_Stage_Reg_0_shiftOperandOut;
  wire [3:0]ID_Stage_Reg_0_src1Out;
  wire [3:0]ID_Stage_Reg_0_src2Out;
  wire [3:0]ID_Stage_Reg_0_statusOut;
  wire [31:0]IF_Stage_0_AdderOut;
  wire [31:0]IF_Stage_0_PCOut;
  wire [31:0]IF_Stage_Reg_0_PCOut;
  wire [31:0]IF_Stage_Reg_0_instrOut;
  wire [31:0]MEM_Stage_Reg_0_ALU_ResOut;
  wire [31:0]MEM_Stage_Reg_0_DataMemoryOut;
  wire [3:0]MEM_Stage_Reg_0_DestOut;
  wire [0:0]MEM_Stage_Reg_0_MEM_R_ENOut;
  wire [0:0]MEM_Stage_Reg_0_WB_ENOut;
  wire [0:0]Net;
  wire Net1;
  wire [3:0]Net2;
  wire [3:0]WB_Stage_0_WB_DestOut;
  wire [0:0]WB_Stage_0_WB_ENOut;
  wire [31:0]WB_Stage_0_WB_ValueOut;
  wire [0:0]clk_0_2;
  wire [31:0]dist_mem_gen_0_spo;
  wire [31:0]dist_mem_gen_2_spo;
  wire [0:0]rst_0_2;
  wire [0:0]xlconstant_1_dout;
  wire [12:0]xlslice_0_Dout;
  wire [12:0]xlslice_1_Dout;

  assign clk_0_2 = clk_0[0];
  assign rst_0_2 = rst_0[0];
  design_1_EXE_Stage_0_0 EXE_Stage_0
       (.ALU_ResIn(EXE_Stage_Reg_0_ALU_ResOut),
        .ALU_ResOut(EXE_Stage_0_ALU_ResOut),
        .EXE_CMDIn(ID_Stage_Reg_0_EXE_CMDOut),
        .IIn(ID_Stage_Reg_0_IOut),
        .Imm24In(ID_Stage_Reg_0_Imm24Out),
        .MEM_R_ENIn(ID_Stage_Reg_0_MEM_R_ENOut),
        .MEM_W_ENIn(ID_Stage_Reg_0_MEM_W_ENOut),
        .PCIn(ID_Stage_Reg_0_PCOut),
        .Val_RmIn(ID_Stage_Reg_0_Val_RmOut),
        .Val_RnIn(ID_Stage_Reg_0_Val_RnOut),
        .WB_ValueIn(WB_Stage_0_WB_ValueOut),
        .branchAddressOut(EXE_Stage_0_branchAddressOut),
        .clk(clk_0_2),
        .rst(rst_0_2),
        .selSrc1In(ForwardingUnit_0_selSrc1Out),
        .selSrc2In(ForwardingUnit_0_selSrc2Out),
        .shiftOperandIn(ID_Stage_Reg_0_shiftOperandOut),
        .statusIn(ID_Stage_Reg_0_statusOut),
        .statusOut(EXE_Stage_0_statusOut));
  design_1_EXE_Stage_Reg_0_0 EXE_Stage_Reg_0
       (.ALU_ResIn(EXE_Stage_0_ALU_ResOut),
        .ALU_ResOut(EXE_Stage_Reg_0_ALU_ResOut),
        .DestIn(ID_Stage_Reg_0_DestOut),
        .DestOut(EXE_Stage_Reg_0_DestOut),
        .MEM_R_ENIn(ID_Stage_Reg_0_MEM_R_ENOut),
        .MEM_R_ENOut(EXE_Stage_Reg_0_MEM_R_ENOut),
        .MEM_W_ENIn(ID_Stage_Reg_0_MEM_W_ENOut),
        .MEM_W_ENOut(EXE_Stage_Reg_0_MEM_W_ENOut),
        .Val_RmIn(ID_Stage_Reg_0_Val_RmOut),
        .Val_RmOut(EXE_Stage_Reg_0_Val_RmOut),
        .WB_ENIn(ID_Stage_Reg_0_WB_ENOut),
        .WB_ENOut(EXE_Stage_Reg_0_WB_ENOut),
        .clk(clk_0_2),
        .clr(Net),
        .rst(rst_0_2));
  design_1_ForwardingUnit_0_0 ForwardingUnit_0
       (.MEM_MEMR_DestIn(EXE_Stage_Reg_0_DestOut),
        .MEM_MEMR_WB_ENIn(EXE_Stage_Reg_0_WB_ENOut),
        .WB_ID_WB_DestIn(MEM_Stage_Reg_0_DestOut),
        .WB_ID_WB_ENIn(MEM_Stage_Reg_0_WB_ENOut),
        .forwardEnIn(xlconstant_1_dout),
        .selSrc1Out(ForwardingUnit_0_selSrc1Out),
        .selSrc2Out(ForwardingUnit_0_selSrc2Out),
        .src1In(ID_Stage_Reg_0_src1Out),
        .src2In(ID_Stage_Reg_0_src2Out));
  design_1_HazardUnit_0_0 HazardUnit_0
       (.EXE_DestIn(ID_Stage_Reg_0_DestOut),
        .EXE_WB_ENIn(ID_Stage_Reg_0_WB_ENOut),
        .HazardOut(Net1),
        .MEM_DestIn(EXE_Stage_Reg_0_DestOut),
        .MEM_R_ENIn(ID_Stage_Reg_0_MEM_R_ENOut),
        .MEM_WB_ENIn(EXE_Stage_Reg_0_WB_ENOut),
        .Src1In(ID_Stage_0_regfileInp1Out),
        .Src2In(ID_Stage_0_regfileInp2Out),
        .TwoSrcIn(ID_Stage_0_TwoSrcOut),
        .forwardENIn(xlconstant_1_dout));
  design_1_ID_Stage_0_0 ID_Stage_0
       (.BOut(ID_Stage_0_BOut),
        .DestOut(ID_Stage_0_DestOut),
        .EXE_CMDOut(ID_Stage_0_EXE_CMDOut),
        .HazardIn(Net1),
        .IOut(ID_Stage_0_IOut),
        .Imm24Out(ID_Stage_0_Imm24Out),
        .MEM_R_ENOut(ID_Stage_0_MEM_R_ENOut),
        .MEM_W_ENOut(ID_Stage_0_MEM_W_ENOut),
        .SOut(ID_Stage_0_SOut),
        .TwoSrcOut(ID_Stage_0_TwoSrcOut),
        .Val_RmOut(ID_Stage_0_Val_RmOut),
        .Val_RnOut(ID_Stage_0_Val_RnOut),
        .WB_DestIn(WB_Stage_0_WB_DestOut),
        .WB_ENIn(WB_Stage_0_WB_ENOut),
        .WB_ENOut(ID_Stage_0_WB_ENOut),
        .WB_ValueIn(WB_Stage_0_WB_ValueOut),
        .clk(clk_0_2),
        .instructionIn(IF_Stage_Reg_0_instrOut),
        .r0(ID_Stage_0_r0),
        .r1(ID_Stage_0_r1),
        .r2(ID_Stage_0_r2),
        .r3(ID_Stage_0_r3),
        .r4(ID_Stage_0_r4),
        .r5(ID_Stage_0_r5),
        .r6(ID_Stage_0_r6),
        .regfileInp1Out(ID_Stage_0_regfileInp1Out),
        .regfileInp2Out(ID_Stage_0_regfileInp2Out),
        .rst(rst_0_2),
        .shiftOperandOut(ID_Stage_0_shiftOperandOut),
        .statusIn(Net2));
  design_1_ID_Stage_Reg_0_0 ID_Stage_Reg_0
       (.BIn(ID_Stage_0_BOut),
        .BOut(ID_Stage_Reg_0_BOut),
        .DestIn(ID_Stage_0_DestOut),
        .DestOut(ID_Stage_Reg_0_DestOut),
        .EXE_CMDIn(ID_Stage_0_EXE_CMDOut),
        .EXE_CMDOut(ID_Stage_Reg_0_EXE_CMDOut),
        .IIn(ID_Stage_0_IOut),
        .IOut(ID_Stage_Reg_0_IOut),
        .Imm24In(ID_Stage_0_Imm24Out),
        .Imm24Out(ID_Stage_Reg_0_Imm24Out),
        .MEM_R_ENIn(ID_Stage_0_MEM_R_ENOut),
        .MEM_R_ENOut(ID_Stage_Reg_0_MEM_R_ENOut),
        .MEM_W_ENIn(ID_Stage_0_MEM_W_ENOut),
        .MEM_W_ENOut(ID_Stage_Reg_0_MEM_W_ENOut),
        .PCIn(IF_Stage_Reg_0_PCOut),
        .PCOut(ID_Stage_Reg_0_PCOut),
        .SIn(ID_Stage_0_SOut),
        .SOut(ID_Stage_Reg_0_SOut),
        .Val_RmIn(ID_Stage_0_Val_RmOut),
        .Val_RmOut(ID_Stage_Reg_0_Val_RmOut),
        .Val_RnIn(ID_Stage_0_Val_RnOut),
        .Val_RnOut(ID_Stage_Reg_0_Val_RnOut),
        .WB_ENIn(ID_Stage_0_WB_ENOut),
        .WB_ENOut(ID_Stage_Reg_0_WB_ENOut),
        .clk(clk_0_2),
        .clr(ID_Stage_Reg_0_BOut),
        .rst(rst_0_2),
        .shiftOperandIn(ID_Stage_0_shiftOperandOut),
        .shiftOperandOut(ID_Stage_Reg_0_shiftOperandOut),
        .src1In(ID_Stage_0_regfileInp1Out),
        .src1Out(ID_Stage_Reg_0_src1Out),
        .src2In(ID_Stage_0_regfileInp2Out),
        .src2Out(ID_Stage_Reg_0_src2Out),
        .statusIn(Net2),
        .statusOut(ID_Stage_Reg_0_statusOut));
  design_1_IF_Stage_0_0 IF_Stage_0
       (.AdderOut(IF_Stage_0_AdderOut),
        .PCOut(IF_Stage_0_PCOut),
        .branchAddressIn(EXE_Stage_0_branchAddressOut),
        .branchTakenIn(ID_Stage_Reg_0_BOut),
        .clk(clk_0_2),
        .freeze(Net1),
        .rst(rst_0_2));
  design_1_IF_Stage_Reg_0_0 IF_Stage_Reg_0
       (.PCIn(IF_Stage_0_AdderOut),
        .PCOut(IF_Stage_Reg_0_PCOut),
        .clk(clk_0_2),
        .clr(ID_Stage_Reg_0_BOut),
        .en(Net1),
        .instrIn(dist_mem_gen_0_spo),
        .instrOut(IF_Stage_Reg_0_instrOut),
        .rst(rst_0_2));
  design_1_MEM_Stage_Reg_0_0 MEM_Stage_Reg_0
       (.ALU_ResIn(EXE_Stage_Reg_0_ALU_ResOut),
        .ALU_ResOut(MEM_Stage_Reg_0_ALU_ResOut),
        .DataMemoryIn(dist_mem_gen_2_spo),
        .DataMemoryOut(MEM_Stage_Reg_0_DataMemoryOut),
        .DestIn(EXE_Stage_Reg_0_DestOut),
        .DestOut(MEM_Stage_Reg_0_DestOut),
        .MEM_R_ENIn(EXE_Stage_Reg_0_MEM_R_ENOut),
        .MEM_R_ENOut(MEM_Stage_Reg_0_MEM_R_ENOut),
        .WB_ENIn(EXE_Stage_Reg_0_WB_ENOut),
        .WB_ENOut(MEM_Stage_Reg_0_WB_ENOut),
        .clk(clk_0_2),
        .clr(Net),
        .rst(rst_0_2));
  design_1_StatusRegister_0_0 StatusRegister_0
       (.clk(clk_0_2),
        .en(ID_Stage_Reg_0_SOut),
        .rst(rst_0_2),
        .statIn(EXE_Stage_0_statusOut),
        .statOut(Net2));
  design_1_WB_Stage_0_0 WB_Stage_0
       (.ALU_ResIn(MEM_Stage_Reg_0_ALU_ResOut),
        .DataMemoryIn(MEM_Stage_Reg_0_DataMemoryOut),
        .MEM_R_ENIn(MEM_Stage_Reg_0_MEM_R_ENOut),
        .WB_DestIn(MEM_Stage_Reg_0_DestOut),
        .WB_DestOut(WB_Stage_0_WB_DestOut),
        .WB_ENIn(MEM_Stage_Reg_0_WB_ENOut),
        .WB_ENOut(WB_Stage_0_WB_ENOut),
        .WB_ValueOut(WB_Stage_0_WB_ValueOut),
        .clk(clk_0_2),
        .rst(rst_0_2));
  design_1_debouncer_0_0 debouncer_0
       (.CLK_I(clk_0_2),
        .SIGNAL_I(rst_0_2));
  design_1_dist_mem_gen_0_0 dist_mem_gen_0
       (.a(xlslice_0_Dout),
        .spo(dist_mem_gen_0_spo));
  design_1_dist_mem_gen_2_0 dist_mem_gen_2
       (.a(xlslice_1_Dout),
        .clk(clk_0_2),
        .d(EXE_Stage_Reg_0_Val_RmOut),
        .spo(dist_mem_gen_2_spo),
        .we(EXE_Stage_Reg_0_MEM_W_ENOut));
  design_1_ila_0_0 ila_0
       (.clk(clk_0_2),
        .probe0(ID_Stage_0_r0),
        .probe1(ID_Stage_0_r1),
        .probe2(ID_Stage_0_r2),
        .probe3(ID_Stage_0_r3),
        .probe4(ID_Stage_0_r4),
        .probe5(ID_Stage_0_r5),
        .probe6(ID_Stage_0_r6),
        .probe7(rst_0_2));
  design_1_vio_0_0 vio_0
       (.clk(clk_0_2));
  design_1_xlconstant_0_0 xlconstant_0
       (.dout(Net));
  design_1_xlconstant_1_0 xlconstant_1
       (.dout(xlconstant_1_dout));
  design_1_xlslice_0_0 xlslice_0
       (.Din(IF_Stage_0_PCOut),
        .Dout(xlslice_0_Dout));
  design_1_xlslice_1_0 xlslice_1
       (.Din(EXE_Stage_Reg_0_ALU_ResOut),
        .Dout(xlslice_1_Dout));
endmodule
