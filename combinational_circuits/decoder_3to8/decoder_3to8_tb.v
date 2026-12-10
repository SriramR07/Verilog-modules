`timescale 1ns/1ps
module tb;
    reg        en;
    reg  [2:0] a;
    wire [7:0] y;
    integer i;

    decoder_3to8 dut (.en(en), .a(a), .y(y));

    initial begin
        $dumpfile("decoder_3to8.vcd");
        $dumpvars(0, tb);
        en = 1;
        for (i = 0; i < 8; i = i + 1) begin
            a = i; #10;
        end

        en = 0; a = 3'd5; #10;   
        $finish;
    end
endmodule