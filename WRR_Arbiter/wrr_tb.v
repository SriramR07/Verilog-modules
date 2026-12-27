`timescale 1ns/10ps

module wrr_arbiter_tb;
  reg         clk;
  reg         rst_n;
  reg  [3:0]  req;
  reg  [11:0] weight;
  wire [3:0]  grant;
  wire        grant_valid;
  wire [1:0]  grant_id;
  integer cnt_a, cnt_b, cnt_c;
  integer k;

  initial clk = 1'b0;
  always #5 clk = ~clk;

  initial begin
    $dumpfile("wrr_arbiter_tb.vcd");
    $dumpvars(0, wrr_arbiter_tb);
  end

  wrr_arbiter U_wrr_arbiter (
    .clk           (clk),
    .rst_n         (rst_n),
    .i_req         (req),
    .i_weight      (weight),
    .o_grant       (grant),
    .o_grant_valid (grant_valid),
    .o_grant_id    (grant_id)
  );

initial begin 
    rst_n  = 1'b0;
    req    = 4'b0000;
    weight = 12'd0;
    cnt_a  = 0;
    cnt_b  = 0;
    cnt_c  = 0; 

    repeat (2) @(posedge clk); 
    rst_n = 1'b1; 

    @(negedge clk);
    weight = {3'd0, 3'd1, 3'd2, 3'd3};  
    req    = 4'b0111;    

    for (k = 0; k < 12; k = k + 1) begin
      @(negedge clk);
      $display("cycle %0d: grant = %b  id = %0d  valid = %b", k, grant, grant_id, grant_valid);
       if (grant_valid && grant_id == 2'd0) cnt_a = cnt_a + 1; 
       if (grant_valid && grant_id == 2'd1) cnt_b = cnt_b + 1; 
       if (grant_valid && grant_id == 2'd2) cnt_c = cnt_c + 1; 
    end 
       if (cnt_a == 6 && cnt_b == 4 && cnt_c == 2) begin
        $display("PASS: A=%0d B=%0d C=%0d (matches weights 3:2:1 over 2 rounds)", cnt_a, cnt_b, cnt_c);
    end 
       else begin
        $display("FAIL: A=%0d B=%0d C=%0d (expected 6, 4, 2)", cnt_a, cnt_b, cnt_c);
    end 
    $finish; 
end 

endmodule