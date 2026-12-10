module tb;
    reg        d;
    reg  [1:0] sel;
    wire [3:0] y;
    integer i;

    demux_1to4 dut (.d(d), .sel(sel), .y(y));
    initial begin
        $dumpfile("demux_1to4.vcd");
        $dumpvars(0, tb);
        $monitor("d=%b sel=%d | y=%b", d, sel, y);

        d = 1;
        for (i = 0; i < 4; i = i + 1) begin
            sel = i; #10;
        end

        d = 0; sel = 2'd2; #10;   // d=0: all outputs 0
        $finish;
    end
endmodule 
