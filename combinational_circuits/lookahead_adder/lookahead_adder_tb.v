`timescale 1ns/1ps
module tb;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;
    integer i, errors;

    cla_4bit dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("cla_4bit.vcd");
        $dumpvars(0, tb);
        errors = 0;

        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i;            // all 512 combinations
            #10;
            if ({cout, sum} !== a + b + cin) begin
                $display("FAIL a=%d b=%d cin=%b | got %d, expected %d",
                         a, b, cin, {cout, sum}, a + b + cin);
                errors = errors + 1;
            end
        end

        if (errors == 0) $display("ALL 512 TESTS PASSED");
        else             $display("%0d TESTS FAILED", errors);
        $finish;
    end
endmodule