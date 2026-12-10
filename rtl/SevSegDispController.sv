`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 07:53:14 PM
// Design Name: 
// Module Name: SevSegDispController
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


module SevSegDispController(
    input logic clk,
    input logic nrst,
    input logic [7:0] digit [7:0],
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
    logic [7:0] counter_dig;
    always_ff@(posedge clk or negedge nrst) begin
    if(!nrst) begin
        {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b11111111;
        AN <= 8'b11111110;
        counter_dig <= 8'b0;
    end else begin
            case(digit[counter_dig])
                8'd0: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10000001;
                8'd1: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b11001111;
                8'd2: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10010010;
                8'd3: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10000110;
                8'd4: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b11001100;
                8'd5: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10100100;
                8'd6: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10100000;
                8'd7: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10001111;
                8'd8: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10000000;
                8'd9: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b10000100;
                default: {DP,CA,CB,CC,CD,CE,CF,CG} <= 8'b11111111;
            endcase
            case(counter_dig[2:0])
                3'b000: AN <= 8'b11111110;
                3'b001: AN <= 8'b11111101;
                3'b010: AN <= 8'b11111011;
                3'b011: AN <= 8'b11110111;
                3'b100: AN <= 8'b11101111;
                3'b101: AN <= 8'b11011111;
                3'b110: AN <= 8'b10111111;
                3'b111: AN <= 8'b01111111;
                default: AN <= 8'b11111111;
            endcase
            counter_dig <= counter_dig + 1'b1;
        end
   end
endmodule
