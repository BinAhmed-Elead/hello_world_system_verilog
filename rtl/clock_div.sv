`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 04:18:46 PM
// Design Name: 
// Module Name: clock_div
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


module clock_div #(
    parameter integer DivBy=2
) (
    input logic clk,
    input logic nrst,
    output logic div_clk
    );
    
    logic [$clog2(DivBy - 1):0] count;
    
    always_ff@(posedge clk or negedge nrst) begin
        if(!nrst) begin
            count <= 0;
            div_clk <= 0;
        end else if(count == (DivBy/2) - 1) begin
            div_clk <= ~div_clk;
            count <= 0;
        end else begin
            count <= count+ 1'b1;
        end
    end
    
endmodule
