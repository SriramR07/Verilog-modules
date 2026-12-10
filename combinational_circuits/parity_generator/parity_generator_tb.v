`timescale 1ns/1ps 
module tb; 
    reg [7:0] data; 
    wire ep, op; 
    parity_generator dut(.data(data), .ep(ep), .op(op)); 
    initial begin 
    $dumpfile("parity_generator.vcd"); 
    $dumpvars(0,tb); 
    data=8'b00000000; #10;
    data=8'b00000001; #10;
    data=8'b00110000; #10;
    data=8'b11111111; #10;
    $finish; 
    end 
endmodule 