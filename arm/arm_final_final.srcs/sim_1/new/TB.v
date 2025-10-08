`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2025 07:03:03 PM
// Design Name: 
// Module Name: TB
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module TB();
    reg  clk_0;
    reg  rst_0;
      design_1_wrapper design_1_i
       (.clk_0(clk_0),
        .rst_0(rst_0));
        

    always #5 clk_0 = ~clk_0;

    initial begin
        clk_0=1'b0;
        rst_0 = 1'b1;
        #15
        rst_0 = 1'b0;
        #200000 $stop;
    end
endmodule
