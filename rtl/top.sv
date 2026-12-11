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
    logic CLK25MHZ;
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
    
    clock_div #(
    .DivBy(4))
    divby4clk(
        .clk(CLK100MHZ),
        .nrst(nrst),
        .div_clk(CLK25MHZ)
    );
    
    logic [15:0] count;
    
        counter_n_bit #(
        .n(16)
    ) counter_16 (
        .clk(CLK2HZ),
        .resetn(nrst),
        .load(1'b0),
        .en(1'b1),
        .load_data(),
        .count(count)
    );
    
    logic [3:0] count_4bit;
        counter_n_bit #(
        .n(4)
    ) counter_4 (
        .clk(CLK2HZ),
        .resetn(nrst),
        .load(1'b0),
        .en(1'b1),
        .load_data(),
        .count(count_4bit)
    );
    
    assign LED = count;
    logic [3:0] digit [7:0];
    logic [31:0] bcd_out;
    
    double_dabble bcd(
    .binary_in(count),
    .bcd_out(bcd_out)
    );
    assign digit[0] = bcd_out[3:0];
    assign digit[1] = bcd_out[7:4];
    assign digit[2] = bcd_out[11:8];
    assign digit[3] = bcd_out[15:12];
    assign digit[4] = bcd_out[19:16];
    assign digit[5] = bcd_out[23:20];
    assign digit[6] = bcd_out[27:24];
    assign digit[7] = bcd_out[31:28];

      sev_seg_top sev_Seg_top (
      .CPU_RESETN(CPU_RESETN),
      .CLK100MHZ(CLK100MHZ),
      .CA(CA),
      .CB(CB),
      .CC(CC),
      .CD(CD),
      .CE(CE),
      .CF(CF),
      .CG(CG),
      .DP(DP),
      .AN(AN),
      .t({digit[7],digit[6],digit[5],digit[4],digit[3],digit[2],digit[1],digit[0]})
  );
  
    

    
endmodule
