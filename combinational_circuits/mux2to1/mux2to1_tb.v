`timescale 1ns/1ps
module mux2to1_tb;
    reg a, b, sel;
    wire y;
    mux2to1 dut(a, b, sel, y);
initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, mux2to1_tb);

    a=0; b=1; sel=0; #10;    
    a=0; b=1; sel=1; #10;   
    a=1; b=0; sel=0; #10;   
    a=1; b=0; sel=1; #10;   
    $finish;
    end
endmodule