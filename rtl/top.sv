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
    output logic [15:0] LED
    );
    
    logic clk;
    logic nrst;
//    assign clk = CLK100MHZ;// for convenience 
    assign nrst = CPU_RESETN;// for convenience
        
    clock_div #(
    .DivBy(100000000))(
        .clk(CLK100MHZ),
        .nrst(nrst),
        .div_clk(clk)
    );
    
    logic [15:0] count;
    
    nBitcounter#(.WIDTH(16))counter(
    .clk(clk),
    .nrst(nrst),
    .count(count)
    );
    assign LED = count;
    
endmodule
