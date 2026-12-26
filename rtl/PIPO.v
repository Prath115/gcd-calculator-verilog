`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 01:01:35
// Design Name: 
// Module Name: PIPO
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


module PIPO(
    output reg [15:0] d_out,
    input Ld,
    input clr,
    input [15:0] d_in,
    input clk
    );
    
    always @(posedge clk)
        begin
            if (clr)
                d_out <= 16'b0;
            else if (Ld)
               d_out <= d_in;
        end
endmodule
