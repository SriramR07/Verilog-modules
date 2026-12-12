`timescale 1ns/1ps
module tb;
    reg  clk, rst, sin;
    wire q1, q2, q3, q4;

    sipo dut (.clk(clk), .rst(rst), .sin(sin),
              .q1(q1), .q2(q2), .q3(q3), .q4(q4));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("sipo.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0t sin=%b | q1 q2 q3 q4 = %b %b %b %b",
                 $time, sin, q1, q2, q3, q4);

        clk = 0; rst = 1; sin = 0;
        #12 rst = 0;
        sin = 1; #10;
        sin = 0; #10;
        sin = 1; #10;
        sin = 1; #10;
        sin = 0; #30;
        $finish;
    end
endmodule