`timescale 1ns/1ps

module tb;
  reg  clk;
  reg  rst;
  reg  sig;
  wire pulse;

  edge_detector dut (.clk(clk), .rst(rst), .sig(sig), .pulse(pulse));

  always #5 clk = ~clk;

  initial begin
    $dumpfile("edge_detector.vcd");
    $dumpvars(0, tb);
    $monitor("t=%0t sig=%b | pulse=%b", $time, sig, pulse);

    clk = 0; rst = 1; sig = 0;
    #12 rst = 0;

    sig = 0; #20;
    sig = 1; #50;      
    sig = 0; #30;
    sig = 1; #20;      
    sig = 0; #30;
    $finish;
  end
endmodule