`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 00:47:00
// Design Name: 
// Module Name: GCD_Datapath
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


module GCD_Datapath(
    output lt,
    output eq,
    output gt,
    input LdA,
    input clrA,
    input LdB,
    input clrB,
    input sel_in1,
    input sel_in2,
    input sel_in,
    input [15:0] data_in,
    input clk
    );
    wire[15:0] Aout,Bout,X,Y,Z,Bus;
    PIPO A(Aout,LdA,clrA,Bus,clk);
    PIPO B(Bout,LdB,clrB,Bus,clk);
    COMPR CMP(lt,eq,gt,Aout,Bout);
    MUX2X1 M0(Bus,data_in,Z,sel_in);
    MUX2X1 M1(X,Aout,Bout,sel_in1);
    MUX2X1 M2(Y,Aout,Bout,sel_in2);
    ALU SUB(Z,X,Y);
endmodule
