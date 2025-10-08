module MEM_Stage(clk, rst, ALU_ResIn, MEM_W_ENIn, MEM_R_ENIn, Value_RmIn, 
                 DataMemoryOut);

    input wire[0:0] clk, rst, MEM_W_ENIn, MEM_R_ENIn;
    input wire[31:0] ALU_ResIn, Value_RmIn;

    output wire[31:0] DataMemoryOut;
	
//	DataMemory datamemory (
//	     .clk(clk), .rst(rst), .ALU_ResIn(ALU_ResIn), .Value_RmIn(Value_RmIn), 
//         .MEM_W_ENIn(MEM_W_ENIn), .MEM_R_ENIn(MEM_R_ENIn), .resultOut(DataMemoryOut)
//    );
    
    dist_mem_gen_1 (
        .a(ALU_ResIn),
        .d(Value_RmIn),
        .clk(clk),
        .we(MEM_W_ENIn),
        .spo(DataMemoryOut)
    );
endmodule
