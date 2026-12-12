`timescale 1ns/1ps 
module tb; 
    reg rst; 
    reg clk; 
    reg D; 
    wire Q;
    wire Qbar;
    d_flipflop dut (.rst(rst), .clk(clk), .D(D), .Q(Q), .Qbar(Qbar)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("d_flipflop.vcd");
        $dumpvars(0,tb); 
        clk=0; rst=1; D=0; 
        #12 rst=0; 
        #10 D=1;
        #10 D=0; 
        #10 D=1; 
        #5 D=0; 
        #4 D=1;  
        #20 $finish; 
    end
endmodule 