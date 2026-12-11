`timescale 1ns/1ps 
module tb; 
    reg [7:0] d; 
    wire [2:0] y; 
    priority_encoder dut (.d(d), .y(y)); 
    initial begin 
        $dumpfile("priority_encoder.vcd"); 
        $dumpvars(0,tb); 
        $monitor("d=%b | y=%b",d,y); 
        d=8'b00000000; #10;
        d=8'b00000001; #10;
        d=8'b00000100; #10; 
        d=8'b10000000; #10; 
        d=8'b00100100; #10; 
        d=8'b00001010; #10; 
        d=8'b11111111; #10; 
        $finish; 
    end 
endmodule   