`timescale 1ns/1ps 
module tb; 
    reg a;
    reg b; 
    reg c; 
    reg d; 
    reg e; 
    wire y; 
    integer i;
    input_5majority dut(.a(a), .b(b), .c(c), .d(d), .e(e), .y(y));
    initial begin 
        $dumpfile("input_5majority.vcd");
        $dumpvars(0,tb); 
        $monitor("abcde=%b%b%b%b%b | y=%b",a,b,c,d,e,y); 
        for (i=0;i<32;i=i+1) begin 
            {a,b,c,d,e}=i; #10; 
        end 
    end 
endmodule 
