`timescale 1ns/1ps 
module tb; 
    reg[3:0] a; 
    reg[3:0] b; 
    reg cin; 
    wire [3:0] sum; 
    wire cout; 
    bcd_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout)); 
    initial begin 
        $dumpfile("bcd_adder.vcd"); 
        $dumpvars(0,tb); 
        $monitor("a=%d b=%d cin=%b | sum=%d cout=%b",a,b,cin,sum,cout);
        a=3; b=4; cin=0; #10; 
        a=5; b=4; cin=0; #10; 
        a=5; b=7; cin=0; #10; 
        a=5; b=5; cin=0; #10; 
        a=9; b=8; cin=0; #10;
        $finish; 
    end 
endmodule 
