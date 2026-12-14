`timescale 1ns/10ps
module jk_latch_tb;
  parameter STEP = 10;  // ns between input changes

  reg     rst_n, en, j, k;
  wire    q, q_n;
  integer errors;

  jk_latch U_jk_latch (
    .rst_n (rst_n),
    .i_en  (en),
    .i_j   (j),
    .i_k   (k),
    .o_q   (q),
    .o_q_n (q_n)
  );

  task check (input exp_q);
    begin
      if (q !== exp_q) begin
        errors = errors + 1;
        $display("ERROR t=%0t en=%b j=%b k=%b: q=%b, expected %b",
                 $time, en, j, k, q, exp_q);
      end
    end
  endtask

  initial begin
    $dumpfile("jk_latch_tb.vcd");
    $dumpvars(0, jk_latch_tb);
  end

  initial begin
    errors = 0;
    rst_n = 1'b0; en = 1'b0; j = 1'b0; k = 1'b0;
    #STEP; check(1'b0);                            // reset -> 0
    rst_n = 1'b1;

    en = 1'b1; j = 1'b1; k = 1'b0; #STEP; check(1'b1);  // set
    j = 1'b0; k = 1'b0;            #STEP; check(1'b1);  // hold
    j = 1'b0; k = 1'b1;            #STEP; check(1'b0);  // reset
    en = 1'b0; j = 1'b1; k = 1'b1; #STEP; check(1'b0);  // toggle inputs, but en = 0: holds

    // NOT tested: j = k = 1 with en = 1. That is the race-around loop,
    // and in zero-delay simulation it hangs the simulator.

    if (errors == 0) begin
      $display("PASS: all JK latch cases matched");
    end else begin
      $display("FAIL: %0d mismatches", errors);
    end
    $finish;
  end
endmodule