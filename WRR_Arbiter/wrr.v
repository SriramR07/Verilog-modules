module priority_enc( 
    input wire [3:0] i_req, 
    output [3:0] o_grant
); 
assign o_grant[0] = i_req[0]; 
assign o_grant[1] = i_req[1] & ~i_req[0]; 
assign o_grant[2] = i_req[2] & ~i_req[1] & ~i_req[0];
assign o_grant[3] = i_req[3] & ~i_req[2] & ~i_req[1] & ~i_req[0];
endmodule 

module rr_arbiter( 
    input wire [3:0] i_eligible, 
    input wire [1:0] i_ptr, 
    output reg [3:0] o_grant 
); 
always @(*) begin 
    o_grant = 4'b0000; 
    case (i_ptr) 
      2'd0: begin 
        if (i_eligible[1]) o_grant = 4'b0010; 
        else if (i_eligible[2]) o_grant = 4'b0100; 
        else if (i_eligible[3]) o_grant = 4'b1000; 
        else if (i_eligible[0]) o_grant = 4'b0001; 
      end
      2'd1: begin 
        if (i_eligible[2]) o_grant = 4'b0100; 
        else if (i_eligible[3]) o_grant = 4'b1000; 
        else if (i_eligible[0]) o_grant = 4'b0001; 
        else if (i_eligible[1]) o_grant = 4'b0010; 
      end 
      2'd2: begin 
        if (i_eligible[3]) o_grant = 4'b1000; 
        else if (i_eligible[0]) o_grant = 4'b0001; 
        else if (i_eligible[1]) o_grant = 4'b0010; 
        else if (i_eligible[2]) o_grant = 4'b0100; 
      end 
      2'd3: begin 
        if (i_eligible[0]) o_grant = 4'b0001; 
        else if (i_eligible[1]) o_grant = 4'b0010; 
        else if (i_eligible[2]) o_grant = 4'b0100; 
        else if (i_eligible[3]) o_grant = 4'b1000; 
      end 
      default : o_grant = 4'b0000;
    endcase 
end
endmodule 

module wrr_slice #(parameter WW=3) ( 
  input wire clk, 
  input wire rst_n, 
  input wire i_req, 
  input wire [WW-1:0] i_weight, 
  input wire i_reload, 
  input wire i_grant, 
  output o_eligible,
  output o_eligible_eff
);
reg [WW-1:0] ir_count_q;
assign o_eligible = i_req && (ir_count_q != 0); 
reg [WW-1:0] is_count_eff; 
always @(*) begin 
  if (i_reload) begin 
    is_count_eff = i_weight; 
  end 
  else begin  
  is_count_eff = ir_count_q; 
  end 
end 
assign o_eligible_eff = i_req && (is_count_eff != 0); 
reg [WW-1:0] is_count_d; 
always @(*) begin 
  if (i_grant) begin 
    is_count_d = is_count_eff - 1; 
  end 
  else begin 
    is_count_d = is_count_eff; 
  end 
end 
always @(posedge clk or negedge rst_n) begin 
  if (!rst_n) begin 
    ir_count_q <= 0; 
  end 
  else begin 
    ir_count_q <= is_count_d; 
  end 
end 
endmodule 

module wrr_arbiter #(parameter WW=3) (
    input wire clk,
    input wire rst_n,
    input wire [3:0] i_req,
    input wire [4*WW-1:0] i_weight,
    output reg [3:0] o_grant,
    output reg o_grant_valid,
    output reg [1:0] o_grant_id
); 

wire [3:0] is_elig;
wire [3:0] is_elig_eff;
wire       is_reload;
wire [3:0] is_grant_d;
wrr_slice #(.WW(WW)) U_slice0 (
  .clk            (clk),
  .rst_n          (rst_n),
  .i_req          (i_req[0]),
  .i_weight       (i_weight[2:0]),
  .i_reload       (is_reload),
  .i_grant        (is_grant_d[0]),
  .o_eligible     (is_elig[0]),
  .o_eligible_eff (is_elig_eff[0])
); 
wrr_slice #(.WW(WW)) U_slice1 (
  .clk            (clk),
  .rst_n          (rst_n),
  .i_req          (i_req[1]),
  .i_weight       (i_weight[5:3]),
  .i_reload       (is_reload),
  .i_grant        (is_grant_d[1]),
  .o_eligible     (is_elig[1]),
  .o_eligible_eff (is_elig_eff[1])
); 
wrr_slice #(.WW(WW)) U_slice2 (
  .clk            (clk),
  .rst_n          (rst_n),
  .i_req          (i_req[2]),
  .i_weight       (i_weight[8:6]),
  .i_reload       (is_reload),
  .i_grant        (is_grant_d[2]),
  .o_eligible     (is_elig[2]),
  .o_eligible_eff (is_elig_eff[2])
);
wrr_slice #(.WW(WW)) U_slice3 (
  .clk            (clk),
  .rst_n          (rst_n),
  .i_req          (i_req[3]),
  .i_weight       (i_weight[11:9]),
  .i_reload       (is_reload),
  .i_grant        (is_grant_d[3]),
  .o_eligible     (is_elig[3]),
  .o_eligible_eff (is_elig_eff[3])
);  
assign is_reload = (is_elig == 4'b0000); 
reg [1:0] ir_ptr_q; 
rr_arbiter U_picker (
  .i_eligible (is_elig_eff),
  .i_ptr      (ir_ptr_q),
  .o_grant    (is_grant_d)
);  

reg [1:0] is_grant_idx; 
always @(*) begin
  case (is_grant_d)
    4'b0001 : is_grant_idx = 2'd0;
    4'b0010 : is_grant_idx = 2'd1;
    4'b0100 : is_grant_idx = 2'd2;
    4'b1000 : is_grant_idx = 2'd3;
    default : is_grant_idx = 2'd0;   // nobody won (0000)
  endcase
end 
always @(posedge clk or negedge rst_n) begin 
  if (!rst_n) begin 
    o_grant <= 0; 
    o_grant_valid <= 0; 
    o_grant_id <= 0; 
  end 
  else begin 
    o_grant <= is_grant_d; 
    o_grant_valid <= (is_grant_d != 0); 
    o_grant_id <= is_grant_idx; 
  end 
end 

always @(posedge clk or negedge rst_n) begin 
  if (!rst_n) begin 
    ir_ptr_q <= 2'd3; 
  end 
  else if (is_grant_d!=0) begin 
    ir_ptr_q <= is_grant_idx; 
  end 
end 
endmodule
