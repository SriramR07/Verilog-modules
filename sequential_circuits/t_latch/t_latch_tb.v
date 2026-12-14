`timescale 1ns/10ps
module t_latch_tb;
  parameter STEP = 10;  // ns between input changes

  reg     rst_n, en, t;
  wire    q, q_n;
  integer errors;

  t_latch U_t_latch (
    .rst_n (rst_n),
    .i_en  (en),
    .i_t   (t),
    .o_q   (q),
    .o_q_n (q_n)
  );

  task check (input exp_q);
    begin
      if (q !== exp_q) begin
        errors = errors + 1;
        $display("ERROR t=%0t en=%b t=%b: q=%b, expected %b",
                 $time, en, t, q, exp_q);
      end
    end
  endtask

  initial begin
    $dumpfile("t_latch_tb.vcd");
    $dumpvars(0, t_latch_tb);
  end

  initial begin
    errors = 0;
    rst_n = 1'b0; en = 1'b0; t = 1'b0;
    #STEP; check(1'b0);                    // reset -> 0 (no force needed now)
    rst_n = 1'b1;

    en = 1'b1; t = 1'b0; #STEP; check(1'b0);  // en = 1, t = 0: hold
    en = 1'b0; t = 1'b1; #STEP; check(1'b0);  // t = 1 but en = 0: hold

    // NOT tested: t = 1 with en = 1. That is the race-around loop,
    // and in zero-delay simulation it hangs the simulator.

    if (errors == 0) begin
      $display("PASS: all T latch cases matched");
    end else begin
      $display("FAIL: %0d mismatches", errors);
    end
    $finish;
  end
endmodule