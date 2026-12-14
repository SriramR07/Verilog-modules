/*
 * Module  : sr_latch
 * What    : gated SR latch (level-sensitive), async active-low reset
 * Inputs  : rst_n, i_en, i_s, i_r
 * Outputs : o_q, o_q_n
 * Note    : planned latch -- o_q holds while i_en = 0.
 *           i_s = i_r = 1 is invalid and drives X.
 *           Non-blocking (<=) used because a latch is a storage element.
 */
module sr_latch (
  input      rst_n,
  input      i_en,
  input      i_s,
  input      i_r,
  output reg o_q,
  output     o_q_n
);
  // {i_s, i_r} codes
  localparam [1:0] SR_HOLD    = 2'b00,
                   SR_RESET   = 2'b01,
                   SR_SET     = 2'b10,
                   SR_INVALID = 2'b11;

  // latch: transparent while i_en = 1, holds otherwise
  always @(*) begin
    if (!rst_n) begin
      o_q <= 1'b0;
    end else if (i_en) begin
      case ({i_s, i_r})
        SR_HOLD    : o_q <= o_q;
        SR_RESET   : o_q <= 1'b0;
        SR_SET     : o_q <= 1'b1;
        SR_INVALID : o_q <= 1'bx;   // not allowed: show it as unknown
        default    : o_q <= 1'bx;
      endcase
    end
  end

  assign o_q_n = ~o_q;
endmodule // sr_latch