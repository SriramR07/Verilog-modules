`timescale 1ns/10ps

module dma_controller_tb;

  reg         clk;
  reg         rst_n;
  reg  [4:0]  reg_addr;
  reg  [31:0] reg_wdata;
  reg         reg_write;
  reg         reg_valid;
  reg  [31:0] mem_rdata;
  reg         mem_ready;
  reg         mem_error;

  wire [31:0] reg_rdata;
  wire [31:0] mem_addr;
  wire [31:0] mem_wdata;
  wire        mem_write;
  wire        mem_valid;
  wire        irq;

  integer errors;
  integer i;

  reg [31:0] mem [0:4095];

  initial clk = 1'b0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("dma_controller.vcd");
    $dumpvars(0, dma_controller_tb);
  end

  dma_controller U_dma_controller (
    .clk          (clk),
    .rst_n        (rst_n),
    .o_irq        (irq),
    .i_reg_addr   (reg_addr),
    .i_reg_wdata  (reg_wdata),
    .o_reg_rdata  (reg_rdata),
    .i_reg_write  (reg_write),
    .i_reg_valid  (reg_valid),
    .o_mem_addr   (mem_addr),
    .o_mem_wdata  (mem_wdata),
    .i_mem_rdata  (mem_rdata),
    .o_mem_write  (mem_write),
    .o_mem_valid  (mem_valid),
    .i_mem_ready  (mem_ready),
    .i_mem_error  (mem_error)
  );

  always @(*) begin
    mem_ready = mem_valid;
    mem_rdata = mem[mem_addr[13:2]];
  end

  always @(posedge clk) begin
    if (mem_valid && mem_write && mem_ready) begin
      mem[mem_addr[13:2]] <= mem_wdata;
    end
  end

  task cpu_write;
    input [4:0]  addr;
    input [31:0] data;
    begin
      @(negedge clk);
      reg_addr  = addr;
      reg_wdata = data;
      reg_valid = 1'b1;
      reg_write = 1'b1;
      @(negedge clk);
      reg_valid = 1'b0;
      reg_write = 1'b0;
    end
  endtask

  initial begin
    rst_n     = 1'b0;
    reg_addr  = 5'd0;
    reg_wdata = 32'd0;
    reg_write = 1'b0;
    reg_valid = 1'b0;
    mem_error = 1'b0;

    repeat (2) @(posedge clk);
    rst_n = 1'b1;

    mem[1024] = 32'hAAAA0001;
    mem[1025] = 32'hBBBB0002;
    mem[1026] = 32'hCCCC0003;
    mem[1027] = 32'hDDDD0004;

    cpu_write(5'h00, 32'h0000_1000);
    cpu_write(5'h04, 32'h0000_2000);
    cpu_write(5'h08, 32'd4);
    cpu_write(5'h0C, 32'd3);

    wait (irq == 1);

    errors = 0;
    for (i = 0; i < 4; i = i + 1) begin
      if (mem[2048 + i] !== mem[1024 + i]) begin
        errors = errors + 1;
        $display("ERROR word %0d: got %h, expected %h",
                 i, mem[2048 + i], mem[1024 + i]);
      end
    end

    if (errors == 0) begin
      $display("PASS: all 4 words copied");
    end else begin
      $display("FAIL: %0d mismatches", errors);
    end

    $finish;
  end

  initial begin
    #5000;
    $display("TIMEOUT: irq never came");
    $finish;
  end

endmodule