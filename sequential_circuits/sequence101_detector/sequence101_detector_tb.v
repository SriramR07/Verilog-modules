`timescale 1ns/1ps 
module tb; 
    reg clk; 
    reg rst;
    reg x;
    wire y;
    sequence101_detector dut (.clk(clk), .rst(rst), .x(x), .y(y)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("sequence101_detector.vcd"); 
        $dumpvars(0,tb); 
        $monitor("t=%0t x=%b  state=%0d y=%b", $time, x, dut.state, y); 
        clk=0; rst=1; x=0; 
        #12 rst=0; 
        x=1; #10; 
        x=0; #10; 
        x=1; #10;
        x=0; #10; 
        x=1; #10; 
        x=0; #10; 
        x=1; #10;
        x=0; #10; 
        x=1; #10; 
        x=0; #10; 
        x=1; #10; 
        x=0; #10; 
        x=1; #10; 
        x=0; #20; 
        $finish;
    end
endmodule 

