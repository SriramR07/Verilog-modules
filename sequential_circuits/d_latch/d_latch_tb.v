`timescale 1ns/10ps
module d_latch_tb;
  parameter STEP = 5;  // ns between input changes

  reg     rst_n, en, d;
  wire    q, q_n;
  integer errors;

  d_latch U_d_latch (
    .rst_n (rst_n),
    .i_en  (en),
    .i_d   (d),
    .o_q   (q),
    .o_q_n (q_n)
  );

  task check (input exp_q);
    begin
      if (q !== exp_q) begin
        errors = errors + 1;
        $display("ERROR t=%0t en=%b d=%b: q=%b, expected %b",
                 $time, en, d, q, exp_q);
      end
    end
  endtask

  initial begin
    $dumpfile("d_latch_tb.vcd");
    $dumpvars(0, d_latch_tb);
  end

  initial begin
    errors = 0;
    rst_n = 1'b0; en = 1'b0; d = 1'b0;
    #STEP; check(1'b0);                    // reset -> 0
    rst_n = 1'b1;

    // transparent: q follows d straight away
    en = 1'b1; d = 1'b1; #STEP; check(1'b1);
    d = 1'b0;            #STEP; check(1'b0);
    d = 1'b1;            #STEP; check(1'b1);

    // closed: q holds 1 whatever d does
    en = 1'b0;           #STEP; check(1'b1);
    d = 1'b0;            #STEP; check(1'b1);
    d = 1'b1;            #STEP; check(1'b1);
    d = 1'b0;            #STEP; check(1'b1);

    // reopen: q picks up d = 0
    en = 1'b1;           #STEP; check(1'b0);

    if (errors == 0) begin
      $display("PASS: all D latch cases matched");
    end else begin
      $display("FAIL: %0d mismatches", errors);
    end
    $finish;
  end
endmodule