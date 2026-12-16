`timescale 1ns/1ps 
module tb; 
    reg clk;
    reg rst; 
    reg en; 
    wire [3:0] count; 
    downcounter_4bit dut(.clk(clk), .rst(rst), .en(en), .count(count)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("downcounter_4bit.vcd"); 
        $dumpvars(0,tb); 
        clk=0; rst=1; en=0; 
        #12 rst=0; 
        en=1; 
        #200;
        en=0; 
        #40; 
        en=1;
        #40; 
        $finish; 
    end
endmodule
