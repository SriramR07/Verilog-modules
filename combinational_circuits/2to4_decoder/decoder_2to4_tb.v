`timescale 1ns/1ps 
module tb; 
    reg en,a1,a0; 
    wire y3,y2,y1,y0; 
    decoder_2to4 dut(.a0(a0), .a1(a1), .en(en), .y0(y0), .y1(y1), .y2(y2), .y3(y3));
    initial begin 
    $dumpfile("decoder_2to4.vcd"); 
    $dumpvars(0,tb); 
    en=1;a0=0;a1=0; #10; 
    en=1;a0=0;a1=1; #10;
    en=1;a0=1;a1=0; #10;
    en=1;a0=1;a1=1; #10; 
    $finish; 
    end 
endmodule  

