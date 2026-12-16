`timescale 1ns/1ps 
module tb; 
    reg clk; 
    reg rst; 
    reg en; 
    reg up; 
    wire [3:0] count; 
    updowncounter_4bit dut (.clk(clk), .rst(rst), .en(en), .up(up), .count(count)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("updowncounter_4bit.vcd"); 
        $dumpvars(0,tb); 
        clk=0; rst=1; en=0; up=0; 
        #12 rst=0; 
        en=1; 
        up=1; 
        #80; 
        up=0; 
        #120; 
        en=0;  
        #40; 
        en=1; up=1; 
        #40;  
        $finish; 
    end
endmodule 