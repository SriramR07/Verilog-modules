`timescale 1ns/1ps 
module tb; 
    reg [3:0] a,b; 
    reg [2:0] op; 
    wire [3:0] result; 
    wire carry, zero; 
    integer i;
    alu_4bit dut(.a(a), .b(b), .op(op), .result(result), .carry(carry), .zero(zero)); 
    initial begin 
        $dumpfile("alu_4bit.vcd"); 
        $dumpvars(0,tb); 
        $monitor("a=%b b=%b op=%b | result=%b carry=%b zero=%b",a,b,op,result,carry,zero);  
        a = 4'd6; b = 4'd3;
        for (i = 0; i < 8; i = i + 1) begin
                op = i; #10;
        end
        a=9; b=9; op=3'b000; #10; 
        a=3; b=5; op=3'b001; #10; 
        a=5; b=5; op=3'b001; #10; 
        a=5; b=10; op=3'b010; #10; 
        $finish; 
    end
endmodule