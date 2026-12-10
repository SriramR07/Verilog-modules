module tb;
    reg  [3:0] b;
    wire [3:0] g;
    integer i;
    bin2gray dut (.b(b), .g(g));

    initial begin
        $dumpfile("bin2gray.vcd");
        $dumpvars(0, tb);
        $monitor("bin=%b (%2d) | gray=%b", b, b, g);

        for (i = 0; i < 16; i = i + 1) begin
            b = i; #10;
        end
        $finish;
    end
endmodule 