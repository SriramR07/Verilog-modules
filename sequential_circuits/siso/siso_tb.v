`timescale 1ns/1ps
module tb;
    reg  clk, rst, sin;
    wire sout;

    siso dut (.clk(clk), .rst(rst), .sin(sin), .sout(sout));

    always #5 clk = ~clk;                  

    initial begin
        $dumpfile("siso.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0t sin=%b | q1=%b q2=%b q3=%b q4=%b | sout=%b",
                 $time, sin, dut.q1, dut.q2, dut.q3, dut.q4, sout);

        clk = 0; rst = 1; sin = 0;
        #12 rst = 0;                      
        sin = 1; #10;
        sin = 0; #10;
        sin = 1; #10;
        sin = 1; #10;
        sin = 0; #50;
        $finish;
    end
endmodule