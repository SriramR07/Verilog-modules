`timescale 1ns/1ps
module tb;
    reg        d0, d1, d2;
    reg  [1:0] sel;
    wire       y;
    integer i;

    mux3to1 dut (.d0(d0), .d1(d1), .d2(d2), .sel(sel), .y(y));

    initial begin
        $dumpfile("mux3to1.vcd");
        $dumpvars(0, tb);
        $monitor("d0=%b d1=%b d2=%b sel=%b | y=%b", d0, d1, d2, sel, y);
        d0 = 1; d1 = 0; d2 = 1;
        for (i = 0; i < 4; i = i + 1) begin
            sel = i; #10;
        end
        d0 = 0; d1 = 1; d2 = 0;
        for (i = 0; i < 4; i = i + 1) begin
            sel = i; #10;
        end

        $finish;
    end
endmodule