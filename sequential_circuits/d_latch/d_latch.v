/*
 * Module  : d_latch
 * What    : gated D latch (level-sensitive), async active-low reset
 * Inputs  : rst_n, i_en, i_d
 * Outputs : o_q, o_q_n
 * Note    : planned latch -- o_q follows i_d while i_en = 1 and holds while i_en = 0.
 *           Non-blocking (<=) used because a latch is a storage element.
 */
module d_latch (
  input      rst_n,
  input      i_en,
  input      i_d,
  output reg o_q,
  output     o_q_n
);
  // latch: transparent while i_en = 1, holds otherwise
  always @(*) begin
    if (!rst_n) begin
      o_q <= 1'b0;
    end else if (i_en) begin
      o_q <= i_d;
    end
  end

  assign o_q_n = ~o_q;
endmodule // d_latch