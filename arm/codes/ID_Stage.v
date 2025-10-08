module ID_Stage(clk, rst, instructionIn, WB_ENIn, WB_DestIn, WB_ValueIn, 
                HazardIn, statusIn, Val_RnOut, Val_RmOut, 
                TwoSrcOut, SOut, BOut, EXE_CMDOut, MEM_W_ENOut, MEM_R_ENOut,
                DestOut, IOut, shiftOperandOut, 
                WB_ENOut, Imm24Out, regfileInp2Out, regfileInp1Out, 
                r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10);

    parameter N = 32;

    input wire clk, rst, WB_ENIn, HazardIn;
    input wire [3:0] WB_DestIn, statusIn;
    input wire [N-1:0] instructionIn, WB_ValueIn;

    output wire [N-1:0] Val_RnOut, Val_RmOut;
    output wire TwoSrcOut, SOut, BOut, MEM_W_ENOut, MEM_R_ENOut, WB_ENOut, IOut;
    output wire [3:0] EXE_CMDOut, DestOut, regfileInp2Out, regfileInp1Out;
    output wire [11:0] shiftOperandOut;
    output wire [23:0] Imm24Out;
    output wire [31:0] r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10;

    // --------------------- Instruction Fields ---------------------
    wire [3:0] opCode, rn, rd, rm, cond;
    wire [1:0] mode;
    wire sBit, iBit;

    assign {cond, mode, opCode, sBit} = {instructionIn[31:28], instructionIn[27:26], instructionIn[24:21], instructionIn[20]};
    assign rn  = instructionIn[19:16];
    assign rd  = instructionIn[15:12];
    assign rm  = instructionIn[3:0];
    assign iBit = instructionIn[25];

    assign shiftOperandOut = instructionIn[11:0];
    assign Imm24Out = instructionIn[23:0];
    assign IOut = iBit;
    assign DestOut = rd;
    assign regfileInp1Out = rn;

    // --------------------- Control Signals ---------------------
    wire [8:0] rawSignals, maskedSignals;
    wire condPassed;

    ControlUnit controlUnit(
        .opCodeIn(opCode),
        .SIn(sBit),
        .modeIn(mode),
        .EXE_CMDOut(rawSignals[3:0]),
        .SOut(rawSignals[4]),
        .BOut(rawSignals[5]),
        .MEM_W_ENOut(rawSignals[6]),
        .MEM_R_ENOut(rawSignals[7]),
        .WB_ENOut(rawSignals[8])
    );

    ConditionCheck conditionCheck(
        .condIn(cond),
        .condOut(condPassed),
        .statusIn(statusIn)
    );

    wire suppressSignals = (~condPassed) | HazardIn;

    Mux2to1 #(9) muxSignals(
        .a(rawSignals),
        .b(9'd0),
        .s(suppressSignals),
        .out(maskedSignals)
    );

    assign {WB_ENOut, MEM_R_ENOut, MEM_W_ENOut, BOut, SOut, EXE_CMDOut} = 
        {maskedSignals[8], maskedSignals[7], maskedSignals[6], maskedSignals[5], maskedSignals[4], maskedSignals[3:0]};

    // --------------------- Register File Access ---------------------
    wire [3:0] secondSrcReg;

    Mux2to1 #(4) muxRegSrc(
        .a(rm),
        .b(rd),
        .s(rawSignals[6]), 
        .out(secondSrcReg)
    );

    assign regfileInp2Out = secondSrcReg;

    RegisterFile registerFile(
        .clk(clk),
        .rst(rst),
        .regWrite(WB_ENIn),
        .readRegister1(rn),
        .readRegister2(secondSrcReg),
        .writeRegister(WB_DestIn),
        .writeData(WB_ValueIn),
        .readData1(Val_RnOut),
        .readData2(Val_RmOut),
        .r0(r0), .r1(r1), .r2(r2), .r3(r3), .r4(r4), .r5(r5),
        .r6(r6), .r7(r7), .r8(r8), .r9(r9), .r10(r10)
    );

    // --------------------- TwoSrc Signal ---------------------
    assign TwoSrcOut = (~iBit) | rawSignals[6];

endmodule
