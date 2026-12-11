`timescale 1ns/1ps 
module tb; 
    reg [3:0] bcd; 
    wire [6:0]seg; 
    integer i; 
    bcd_to_7seg dut (.bcd(bcd), .seg(seg)); 
    initial begin 
        $dumpfile("bcd_to_7seg.vcd");
        $dumpvars(0,tb); 
        $monitor("bcd=%d | seg=%b",bcd,seg); 
        for (i=0;i<16;i=i+1) begin 
            bcd=i; #10; 
        end 
    end 
endmodule 
