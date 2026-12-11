`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/11/2026 02:46:08 PM
// Design Name: 
// Module Name: tb_top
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


module tb_top;
    logic clk;
    logic nrst;
    logic [15:0] LED;
    logic [7:0] AN;
    logic CA,CB,CC,CD,CE,CF,CG,DP;
    
 top ut(
    .CLK100MHZ(clk),
    .CPU_RESETN(nrst),
    .LED(LED),
    .AN(AN),
    .CA(CA),
    .CB(CB),
    .CC(CC),
    .CD(CD),
    .CE(CE),
    .CF(CF),
    .CG(CG),
    .DP(DP)
    );
    
    always #5 clk = ~clk;
    
    initial begin
        clk = 0;
        nrst = 1;
        #5
        nrst = 0;
        #5
        nrst = 1;
    end
endmodule
