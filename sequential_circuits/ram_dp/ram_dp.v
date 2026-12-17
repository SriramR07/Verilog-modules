module ram_dp (
  input            clk,
  input            we,
  input      [3:0] waddr,
  input      [7:0] din,
  input      [3:0] raddr,
  output reg [7:0] dout
);
  reg [7:0] mem [0:15];

  always @(posedge clk) begin
    if (we) begin
      mem[waddr] <= din;        
    end
    dout <= mem[raddr];         
  end
endmodule