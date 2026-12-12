`timescale 1ns/1ps 
module tb; 
    reg rst; 
    reg clk; 
    reg J;
    reg K;
    wire Q; 
    wire Qbar; 
    jk_flipflop dut (.rst(rst), .clk(clk), .J(J), .K(K), .Q(Q), .Qbar(Qbar)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("jk_flipflop.vcd"); 
        $dumpvars(0,tb);
        clk=0; rst=1; J=0; K=0; 
        #12 rst=0; 
        J=1; K=0; #20;   
        J=0; K=0; #20;   
        J=0; K=1; #20;
        J=1; K=1; #40;
        $finish; 
    end 
endmodule 