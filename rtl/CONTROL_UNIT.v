`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 01:29:28
// Design Name: 
// Module Name: CONTROL_UNIT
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


module CONTROL_UNIT(
    output reg LdA,
    output reg clrA,
    output reg LdB,
    output reg clrB,
    output reg sel_in,
    output reg sel_in1,
    output reg sel_in2,
    output reg done,
    input start,
    input lt,
    input eq,
    input gt,
    input clk,
    input reset
    );
    
    reg [2:0] state;
    parameter S0=3'b000,S1=3'b001,S2=3'b010,S3=3'b011,S4=3'b100,S5=3'b101,S_CMP=3'b110;
    
    always @(posedge clk)
        begin
            if (reset)
                state <= S0;
            else
            begin
                case (state)
                    S0: if (start)
                            state <= S1;
                    S1: state <= S_CMP;
                    S_CMP: state <= S2;
                    S2: if (lt)
                            state <= S3;
                        else if  (gt)
                             state <= S4;
                        else if (eq)
                            state <= S5;
                    S3: if (lt)
                            state <= S3;
                        else if  (gt)
                             state <= S4;
                        else if (eq)
                            state <= S5;
                    S4:  if (lt)
                            state <= S3;
                        else if  (gt)
                             state <= S4;
                        else if (eq)
                            state <= S5;
                    S5: state <= S5;
                    default: state <= S0;
                 endcase
            end
        end
        
//        // Combinational output logic (always @(*) with defaults prevents latches)
//    always @(*) begin
//        LdA     = 1'b0;
//        clrA    = 1'b0;
//        LdB     = 1'b0;
//        clrB    = 1'b0;
//        sel_in  = 1'b0;
//        sel_in1 = 1'b0;
//        sel_in2 = 1'b1;
//        done    = 1'b0;

//        case (state)
//            S0: ;
//            S1: LdA = 1'b1;
//            S2: LdB = 1'b1;
//            S3: begin sel_in = 1'b1; sel_in1 = 1'b1; sel_in2 = 1'b0; LdB = 1'b1; end // B = B - A
//            S4: begin sel_in = 1'b1; sel_in1 = 1'b0; sel_in2 = 1'b1; LdA = 1'b1; end // A = A - B
//            S5: done = 1'b1;
//            default: ;
//        endcase
//    end
        
        always @(*)
            begin
                case(state)
                    S0: begin  LdA =0; clrA=0; LdB = 0; clrB=0;
                         sel_in =0; sel_in1=0;sel_in2=1;done = 0; end 
                    S1: begin  sel_in = 0; clrA=0; clrB=0; LdA = 1; LdB = 0; end
                    S_CMP: begin   sel_in = 0; clrA=0; clrB=0; LdA = 0; LdB = 1; end
                    S2: if (eq) done =1;
                                        else if (lt) begin
                                                    sel_in2 = 0; sel_in1=1; sel_in=1;  LdB=1; LdA=0;
                                                end
                                        else if (gt) begin
                                                    sel_in2 = 1; sel_in1 = 0; sel_in=1;  LdA =1; LdB=0;
                                                   end          
                    S3: if (eq) done =1;
                                else if (lt) begin
                                            sel_in2 = 0; sel_in1=1; sel_in=1;  LdB=1; LdA=0;
                                        end
                                else if (gt) begin
                                            sel_in2 = 1; sel_in1 = 0; sel_in=1; LdA =1; LdB=0;
                                        end
                    S4: if (eq) done =1;
                                else if (lt) begin
                                            sel_in2 = 0; sel_in1=1; sel_in=1;  LdB=1; LdA=0;
                                        end
                                else if (gt) begin
                                            sel_in2 = 1; sel_in1 = 0; sel_in=1;  LdA =1; LdB=0;
                                        end
                    S5: begin  sel_in=0; done = 1; LdA=0; LdB=0; end
                    default:  begin  LdA =0; clrA=0; LdB = 0; clrB=0;
                            sel_in =0; sel_in1=0; sel_in2=1; done = 0; end
                endcase
            end
endmodule
