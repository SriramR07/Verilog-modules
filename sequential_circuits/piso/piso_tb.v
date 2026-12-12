`timescale 1ns/1ps
module tb;
    reg  clk, rst, load;
    reg  d1, d2, d3, d4;
    wire sout;
    piso dut (.clk(clk), .rst(rst), .load(load),
              .d1(d1), .d2(d2), .d3(d3), .d4(d4), .sout(sout));
    always #5 clk = ~clk;
    initial begin
        $dumpfile("piso.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0t load=%b | q1 q2 q3 q4 = %b %b %b %b | sout=%b",
                 $time, load, dut.q1, dut.q2, dut.q3, dut.q4, sout);

        clk = 0; rst = 1; load = 0;
        d1 = 0; d2 = 0; d3 = 0; d4 = 0;
        #12 rst = 0;
        d1 = 1; d2 = 0; d3 = 1; d4 = 1;
        load = 1; #10;              
        load = 0;                   
        #50 $finish;
    end
endmodule