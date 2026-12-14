`timescale 1ns/10ps
module sr_latch_tb;
  parameter STEP = 10;  // ns between input changes

  reg     rst_n, en, s, r;
  wire    q, q_n;
  integer errors;

  sr_latch U_sr_latch (
    .rst_n (rst_n),
    .i_en  (en),
    .i_s   (s),
    .i_r   (r),
    .o_q   (q),
    .o_q_n (q_n)
  );

  // compare q with the expected value and count mismatches
  task check (input exp_q);
    begin
      if (q !== exp_q) begin
        errors = errors + 1;
        $display("ERROR t=%0t en=%b s=%b r=%b: q=%b, expected %b",
                 $time, en, s, r, q, exp_q);
      end
    end
  endtask

  initial begin
    $dumpfile("sr_latch_tb.vcd");
    $dumpvars(0, sr_latch_tb);
  end

  initial begin
    errors = 0;
    rst_n = 1'b0; en = 1'b0; s = 1'b0; r = 1'b0;  // every input set at t = 0
    #STEP; check(1'b0);                            // reset -> 0
    rst_n = 1'b1;

    en = 1'b1; s = 1'b1; r = 1'b0; #STEP; check(1'b1);  // set
    s = 1'b0; r = 1'b0;            #STEP; check(1'b1);  // hold
    s = 1'b0; r = 1'b1;            #STEP; check(1'b0);  // reset
    en = 1'b0; s = 1'b1; r = 1'b0; #STEP; check(1'b0);  // en = 0: ignored
    en = 1'b1;                     #STEP; check(1'b1);  // en = 1: set
    s = 1'b1; r = 1'b1;            #STEP; check(1'bx);  // invalid -> X

    if (errors == 0) begin
      $display("PASS: all SR latch cases matched");
    end else begin
      $display("FAIL: %0d mismatches", errors);
    end
    $finish;
  end
endmodule