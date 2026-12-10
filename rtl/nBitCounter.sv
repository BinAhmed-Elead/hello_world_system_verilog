`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/10/2026 03:26:43 PM
// Design Name: 
// Module Name: counter_8bit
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


module nBitcounter #(
    parameter WIDTH = 16
    )(
    input logic clk,
    input logic nrst,
    output logic [WIDTH-1:0] count
    );
    
    always_ff@(posedge clk or negedge nrst) begin
    
        if(!nrst)
            count <= 1'b0;
        else
            count <= count + 1'b1;
        
    end
endmodule
