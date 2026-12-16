`timescale 1ns/1ps 
module tb; 
    reg clk; 
    reg rst; 
    wire q1;
    wire q2; 
    wire q3; 
    wire q4; 
    johnson_counter4bit dut (.clk(clk), .rst(rst), .q1(q1), .q2(q2), .q3(q3), .q4(q4)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("johnson_counter4bit.vcd"); 
        $dumpvars(0,tb);
        $monitor("t=%0t | q1 q2 q3 q4=%b %b %b %b", $time,q1,q2,q3,q4);  
        clk=0; rst=1; 
        #12 rst=0; 
        #160; 
        $finish;
    end
endmodule
