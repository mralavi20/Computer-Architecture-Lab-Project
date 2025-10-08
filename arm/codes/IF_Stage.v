module IF_Stage(clk, rst, freeze, branchTakenIn, PCOut, AdderOut, branchAddressIn);
    parameter N = 32;

    input wire[0:0] clk, rst, freeze, branchTakenIn;
    input wire[N - 1:0] branchAddressIn;
    output wire [N - 1:0] PCOut, AdderOut;
    
    wire[N - 1:0] PCRegIn;

    Adder #(N) adder(  
        .a(32'd1), .b(PCOut), .out(AdderOut)
    );
    
    
    RegisterPosEdge #(N) PC(  
        .in(PCRegIn), .clk(clk), .en(~freeze), .rst(rst), .out(PCOut)
    ); 

    Mux2to1 #(N) muxPC(  
        .a(AdderOut), .b(branchAddressIn), .s(branchTakenIn), .out(PCRegIn)
    ); 



endmodule