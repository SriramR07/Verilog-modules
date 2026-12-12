`timescale 1ns/1ps 
module tb; 
    reg rst; 
    reg clk; 
    reg T; 
    wire Q;
    wire Qbar; 
    t_flipflop dut (.rst(rst), .clk(clk), .T(T), .Q(Q), .Qbar(Qbar)); 
    always #5 clk=~clk; 
    initial begin 
        $dumpfile("t_flipflop.vcd"); 
        $dumpvars(0,tb); 
        clk=0; rst=1; T=0; 
        #12 rst=0; 
        #10 T=1; 
        #10 T=0; 
        #10 T=1;
        #5 T=0; 
        #4 T=1; 
        #20 $finish; 
    end 
endmodule


