`timescale 1ns/1ps

module tb;
  reg        clk, we;
  reg  [3:0] waddr, raddr;
  reg  [7:0] din;
  wire [7:0] dout;
  integer i;

  ram_dp dut (.clk(clk), .we(we), .waddr(waddr), .din(din),
              .raddr(raddr), .dout(dout));

  always #5 clk = ~clk;

  initial begin
    $dumpfile("ram_dp.vcd");
    $dumpvars(0, tb);
    $monitor("t=%0d we=%b waddr=%0d din=%h raddr=%0d | dout=%h",
             $time, we, waddr, din, raddr, dout);

    clk = 0; we = 0; waddr = 0; raddr = 0; din = 0;
    #12;
    we = 1;
    for (i = 0; i < 4; i = i + 1) begin
      waddr = i;
      din   = 8'hB0 + i;
      #10;
    end
    for (i = 0; i < 4; i = i + 1) begin
      waddr = 4 + i;
      din   = 8'hB4 + i;
      raddr = i;
      #10;
    end
    waddr = 2; din = 8'hFF; raddr = 2;
    #10;                       
    we = 0;
    #10;                       
    $finish;
  end
endmodule