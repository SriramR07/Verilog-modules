`timescale 1ns/1ps
module tb;
    reg  clk, rst, load;
    reg  d1, d2, d3, d4;
    wire q1, q2, q3, q4;
    pipo dut (.clk(clk), .rst(rst), .load(load),
              .d1(d1), .d2(d2), .d3(d3), .d4(d4),
              .q1(q1), .q2(q2), .q3(q3), .q4(q4));
    always #5 clk = ~clk;
    initial begin
        $dumpfile("pipo.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0t load=%b d=%b%b%b%b | q=%b%b%b%b",
                 $time, load, d1, d2, d3, d4, q1, q2, q3, q4);
        clk = 0; rst = 1; load = 0;
        d1 = 0; d2 = 0; d3 = 0; d4 = 0;
        #12 rst = 0;
        d1 = 1; d2 = 0; d3 = 1; d4 = 1; #20;
        load = 1; #10;
        load = 0;
        d1 = 0; d2 = 1; d3 = 0; d4 = 0; #20;
        load = 1; #10;
        load = 0; #20;
        $finish;
    end
endmodule