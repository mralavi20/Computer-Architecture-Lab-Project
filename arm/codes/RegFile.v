module RegisterFile(clk, rst, regWrite, //??
                    readRegister1, readRegister2,
                    writeRegister, writeData,
                    readData1, readData2,r0, r1, r2, r3, r4, r5, r6,r7,r8,r9,r10);
                    
    parameter WORD_LEN = 32;
    parameter WORD_COUNT = 16;

    input clk, rst, regWrite;
    input [3:0] readRegister1, readRegister2, writeRegister;
    input [WORD_LEN - 1:0] writeData;
 
    output [WORD_LEN - 1:0] readData1, readData2, r0, r1, r2, r3, r4, r5, r6,r7,r8,r9,r10;

    reg [WORD_LEN - 1:0] registerFile [0:WORD_COUNT - 1];
    
    assign r0 = registerFile[0];
    assign r1 = registerFile[1];
    assign r2 = registerFile[2];
    assign r3 = registerFile[3];
    assign r4 = registerFile[4];
    assign r5 = registerFile[5];
    assign r6 = registerFile[6];
    assign r7 = registerFile[7];
    assign r8 = registerFile[8];
    assign r9 = registerFile[9];
    assign r10 = registerFile[10];


    integer i;
    initial begin
        for (i = 0; i < WORD_COUNT; i = i + 1)
            registerFile[i] <= i;
    end

    always @(negedge clk) begin
        if (rst)
            for (i = 0; i < WORD_COUNT; i = i + 1)
                registerFile[i] <= i;
        if (regWrite)
            registerFile[writeRegister] <= writeData;
    end

    // for some instructions readData is don't care
    assign readData1 = registerFile[readRegister1];
    assign readData2 = registerFile[readRegister2]; 
endmodule
