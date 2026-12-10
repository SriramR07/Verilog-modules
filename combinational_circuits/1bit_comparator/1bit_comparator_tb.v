`timescale 1ns/1ps 
module tb; 
    reg a,b;
    wire gt,eq,lt; 
    comp1 dut(.a(a), .b(b), .gt(gt), .eq(eq), .lt(lt));
    initial begin 
        $dumpfile("comp1.vcd"); 
        $dumpvars(0,tb);
        a=0; b=0; #10; 
        a=0; b=1; #10; 
        a=1; b=0; #10; 
        a=1; b=1; #10; 
        $finish; 
    end 
endmodule 

