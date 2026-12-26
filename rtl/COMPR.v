`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 01:12:33
// Design Name: 
// Module Name: COMPR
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


module COMPR(
    output lt,
    output eq,
    output gt,
    input [15:0] I1,
    input [15:0] I2
    );
    
    
    assign lt = (I1<I2);
    assign gt = (I1>I2);
    assign eq = (I1==I2);
    
endmodule
