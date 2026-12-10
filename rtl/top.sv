`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 03:10:29 PM
// Design Name: 
// Module Name: top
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


module top(
    input logic CLK100MHZ,
    input logic CPU_RESETN,
//    input logic [15:0] SW,
    output logic [15:0] LED,
    output logic [7:0] AN,
    output logic CA,
    output logic CB,
    output logic CC,
    output logic CD,
    output logic CE,
    output logic CF,
    output logic CG,
    output logic DP
    );
    
    logic CLK2HZ;
    logic nrst;
//    assign clk = CLK100MHZ;// for convenience 
    assign nrst = CPU_RESETN;// for convenience
        
    clock_div #(
    .DivBy(50000000))
    twoHzClk(
        .clk(CLK100MHZ),
        .nrst(nrst),
        .div_clk(CLK2HZ)
    );
    
    logic [15:0] count;
    
    nBitcounter#(.WIDTH(16))counter(
    .clk(CLK2HZ),
    .nrst(nrst),
    .count(count)
    );
    
    assign LED = count;
    logic [7:0] digit [7:0];
    assign digit[0] = count[3:0];
    assign digit[1] = count[3:0];
    assign digit[2] = count[3:0];
    assign digit[3] = count[3:0];
    assign digit[4] = count[3:0];
    assign digit[5] = count[3:0];
    assign digit[6] = count[3:0];
    assign digit[7] = count[3:0];
    
    SevSegDispController sev_seg(
    .clk(CLK100MHZ),
    .nrst(nrst),
    .digit(digit),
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
    
endmodule
