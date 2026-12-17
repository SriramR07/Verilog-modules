`timescale 1ns/1ps

module tb;
  reg        clk, we;
  reg  [3:0] addr;
  reg  [7:0] din;
  wire [7:0] dout;
  integer i;

  ram_sp dut (.clk(clk), .we(we), .addr(addr), .din(din), .dout(dout));

  always #5 clk = ~clk;

  initial begin
    $dumpfile("ram_sp.vcd");
    $dumpvars(0, tb);
    $monitor("t=%0d we=%b addr=%0d din=%h | dout=%h", $time, we, addr, din, dout);

    clk = 0; we = 0; addr = 0; din = 0;
    #12;
    we = 1;
    for (i = 0; i < 8; i = i + 1) begin
      addr = i;
      din  = 8'hA0 + i;
      #10;
    end
    we = 0;
    for (i = 0; i < 8; i = i + 1) begin
      addr = i;
      #10;
    end

    $finish;
  end
endmodule