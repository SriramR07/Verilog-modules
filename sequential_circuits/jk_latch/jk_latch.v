/*
 * Module  : jk_latch
 * What    : gated JK latch (level-sensitive), async active-low reset
 * Inputs  : rst_n, i_en, i_j, i_k
 * Outputs : o_q, o_q_n
 * Note    : planned latch. WARNING: i_j = i_k = 1 with i_en = 1 is a
 *           combinational loop (race-around condition). In zero-delay
 *           simulation it never settles and the simulator hangs.
 *           Use an edge-triggered JK flip-flop in real designs.
 */
module jk_latch (
  input      rst_n,
  input      i_en,
  input      i_j,
  input      i_k,
  output reg o_q,
  output     o_q_n
);
  wire is_q_d;

  // next value: Q+ = J.Q' + K'.Q
  assign is_q_d = (i_j & ~o_q) | (~i_k & o_q);

  // latch: transparent while i_en = 1, holds otherwise
  always @(*) begin
    if (!rst_n) begin
      o_q <= 1'b0;
    end else if (i_en) begin
      o_q <= is_q_d;
    end
  end

  assign o_q_n = ~o_q;
endmodule // jk_latch