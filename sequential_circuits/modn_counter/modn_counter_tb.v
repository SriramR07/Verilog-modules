`timescale 1ns/1ps

module tb;
  reg        clk;
  reg        rst;
  reg        en;
  wire [2:0] count6;     // WIDTH = 3 for the mod-6 copy
  wire [3:0] count10;    // WIDTH = 4 for the mod-10 copy

  // mod-6 copy: counts 0..5
  modn_counter #(.N(6), .WIDTH(3)) U_mod6 (
    .clk   (clk),
    .rst   (rst),
    .en    (en),
    .count (count6)
  );

  // mod-10 copy: counts 0..9
  modn_counter #(.N(10), .WIDTH(4)) U_mod10 (
    .clk   (clk),
    .rst   (rst),
    .en    (en),
    .count (count10)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("modn_counter.vcd");
    $dumpvars(0, tb);
    $monitor("t=%0t | mod6=%0d  mod10=%0d", $time, count6, count10);

    clk = 0; rst = 1; en = 0;
    #12 rst = 0;
    en = 1;
    #250;              // 25 cycles
    en = 0;
    #30;               // hold
    $finish;
  end
endmodule