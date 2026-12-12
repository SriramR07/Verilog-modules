`timescale 1ns/1ps
module tb;
    reg  clk, rst, S, R;
    wire Q, Qbar;

    sr_flipflop dut (.clk(clk), .rst(rst), .S(S), .R(R), .Q(Q), .Qbar(Qbar));

    always #5 clk = ~clk;              

    initial begin
        $dumpfile("sr_flipflop.vcd");
        $dumpvars(0, tb);
        $monitor("t=%0t S=%b R=%b | Q=%b Qbar=%b", $time, S, R, Q, Qbar);

        clk = 0; rst = 1; S = 0; R = 0;
        #12 rst = 0;                   

        S = 1; R = 0; #20;             
        S = 0; R = 0; #20;             
        S = 0; R = 1; #20;             
        S = 0; R = 0; #20;             
        S = 1; R = 1; #20;             
        S = 1; R = 0; #20;             
        $finish;
    end
endmodule 
