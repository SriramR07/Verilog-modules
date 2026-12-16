module edge_detector (
  input  clk,
  input  rst,
  input  sig,
  output pulse
);
reg sig_d;      
reg sig_prev;   
always @(posedge clk) begin
    if (rst) begin
      sig_d    <= 1'b0;
      sig_prev <= 1'b0;
    end else begin
      sig_d    <= sig;       
      sig_prev <= sig_d;     
    end
  end
assign pulse = sig_d & ~sig_prev;
endmodule