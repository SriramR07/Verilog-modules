`timescale 1ns/10ps 
module fp_mul_tb;
  reg         clk;
  reg         rst_n;
  reg         valid_in;
  reg  [31:0] a;
  reg  [31:0] b; 

  wire        valid_out;
  wire [31:0] result;
  wire        flag_overflow;
  wire        flag_underflow;
  wire        flag_invalid; 

  integer errors; 

  initial clk = 1'b0;
  always #5 clk = ~clk; 

  initial begin
    $dumpfile("fp_mul_tb.vcd");
    $dumpvars(0, fp_mul_tb);
  end 
  fp_mul U_fp_mul (
    .clk              (clk),
    .rst_n            (rst_n),
    .i_valid          (valid_in),
    .i_a              (a),
    .i_b              (b),
    .o_valid          (valid_out),
    .o_result         (result),
    .o_flag_overflow  (flag_overflow),
    .o_flag_underflow (flag_underflow),
    .o_flag_invalid   (flag_invalid)
  ); 

  task check;
    input [31:0]   in_a;
    input [31:0]   in_b;
    input [31:0]   exp_result;
    input          exp_nan;      
    input [2:0]    exp_flags;    
    input [8*24:1] name;
    reg            ok;
    begin
      @(negedge clk);
      a        = in_a;
      b        = in_b;
      valid_in = 1'b1;
      @(negedge clk);
      valid_in = 1'b0;

      @(posedge valid_out);      
      #1;                        

      if (exp_nan)
        ok = (result[30:23] == 8'hFF) && (result[22:0] != 0);
      else
        ok = (result === exp_result);
      ok = ok && ({flag_overflow, flag_underflow, flag_invalid} === exp_flags);

      if (ok) begin
        $display("PASS %0s: result = %h  flags = %b", name, result,
                 {flag_overflow, flag_underflow, flag_invalid});
      end else begin
        errors = errors + 1;
        $display("FAIL %0s: got %h flags %b, expected %h flags %b", name, result,
                 {flag_overflow, flag_underflow, flag_invalid}, exp_result, exp_flags);
      end
      @(negedge clk);
    end
  endtask 

    initial begin
    rst_n    = 1'b0;
    valid_in = 1'b0;
    a        = 32'd0;
    b        = 32'd0;
    errors   = 0;
    repeat (2) @(posedge clk);
    rst_n = 1'b1;

    check(32'h3FC00000, 32'h40200000, 32'h40700000, 0, 3'b000, "1.5 x 2.5 = 3.75");
    check(32'h40000000, 32'h40400000, 32'h40C00000, 0, 3'b000, "2 x 3 = 6");
    check(32'h3FC00000, 32'h3FC00000, 32'h40100000, 0, 3'b000, "1.5 x 1.5 = 2.25");
    check(32'hBFC00000, 32'h40200000, 32'hC0700000, 0, 3'b000, "-1.5 x 2.5 = -3.75");
    check(32'h3F000000, 32'h3F000000, 32'h3E800000, 0, 3'b000, "0.5 x 0.5 = 0.25");
    check(32'h00000000, 32'h40A00000, 32'h00000000, 0, 3'b000, "0 x 5 = 0");
    check(32'h7F800000, 32'h40000000, 32'h7F800000, 0, 3'b000, "inf x 2 = inf");
    check(32'h00000000, 32'h7F800000, 32'h7FC00000, 1, 3'b001, "0 x inf = NaN");
    check(32'h7FC00000, 32'h3F800000, 32'h7FC00000, 1, 3'b000, "NaN x 1 = NaN");
    check(32'h7F000000, 32'h7F000000, 32'h7F800000, 0, 3'b100, "overflow");
    check(32'h00800000, 32'h00800000, 32'h00000000, 0, 3'b010, "underflow");
    check(32'h3F800001, 32'h3F800001, 32'h3F800002, 0, 3'b000, "rounding");
    check(32'h3FFFFFFF, 32'h3FFFFFFF, 32'h407FFFFE, 0, 3'b000, "near-max mantissa");

    if (errors == 0) $display("ALL 13 TESTS PASSED");
    else             $display("%0d TEST(S) FAILED", errors);
    $finish;
  end 
endmodule
