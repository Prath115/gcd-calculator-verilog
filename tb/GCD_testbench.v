`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 02:33:52
// Design Name: 
// Module Name: GCD_testbench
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


module GCD_testbench;
    reg [15:0] data_in;
    reg clk,start,reset;
    wire lt, eq, gt, LdA, clrA, LdB, clrB, sel_in, sel_in1, sel_in2, done;
    
    GCD_Datapath DP(lt,eq,gt,LdA,clrA,LdB,clrB,sel_in1,sel_in2,sel_in,data_in,clk);
    CONTROL_UNIT CU(LdA,clrA,LdB,clrB, sel_in, sel_in1, sel_in2, done, start, lt, eq, gt, clk,reset);
    
    
    // 100 MHz clock (10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    // Reusable task to test a pair of numbers
    task run_test(input [15:0] a, input [15:0] b, input [15:0] expected);
        begin
            // Reset FSM
            reset = 1; start = 0; data_in = 0;
            @(posedge clk);
            #1; reset = 0;

            // Start transaction
            start = 1;
            @(posedge clk); // S0 -> S1
            #1; start = 0;
            data_in = a;

            @(posedge clk); // S1 -> S2 (loads A)
            #1; data_in = b;

            @(posedge clk); // S2 -> S3/S4/S5 (loads B)

            // Wait for computation to complete
            wait(done == 1);
            #1;

            if (DP.Aout === expected)
                $display("[PASS] GCD(%0d, %0d) = %0d (Expected: %0d) at T=%0t", a, b, DP.Aout, expected, $time);
            else
                $display("[FAIL] GCD(%0d, %0d) = %0d (Expected: %0d) at T=%0t", a, b, DP.Aout, expected, $time);
        end
    endtask

    initial begin
        run_test(143, 78, 13);
        run_test(48,  18, 6);
        run_test(100, 25, 25);
        run_test(17,  13, 1);
        run_test(55,  55, 55);

        $display("All tests completed.");
        $finish;
    end

//    initial
//        begin
//            clk = 0;
//            #3 start =1;
//            #500 $finish;
//        end 
        
//    always #5 clk = ~ clk;
    
//    initial
//        begin
//            #22 data_in = 143; #10 data_in = 78;
//        end 
//    initial
//        begin
//            $monitor("T=%d, Output = %d, done = %b,Aout=%d", $time, (done ? DP.Aout : 16'd0), done,DP.Aout);
//        end 


endmodule
