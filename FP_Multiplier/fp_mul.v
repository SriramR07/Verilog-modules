module fp_mul ( 
    input clk, 
    input rst_n, 
    input i_valid, 
    input [31:0] i_a, 
    input [31:0] i_b, 
    output reg o_valid, 
    output reg [31:0] o_result, 
    output reg o_flag_overflow, 
    output reg o_flag_underflow, 
    output reg o_flag_invalid 
); 

wire is_sign_a;  
wire [7:0] is_exp_a; 
wire [22:0] is_frac_a; 
wire [23:0] is_mant_a; 
assign is_sign_a = i_a[31]; 
assign is_exp_a = i_a[30:23]; 
assign is_frac_a = i_a[22:0]; 
assign is_mant_a = {1'b1,is_frac_a};  

wire is_sign_b;  
wire [7:0] is_exp_b; 
wire [22:0] is_frac_b; 
wire [23:0] is_mant_b; 
assign is_sign_b = i_b[31]; 
assign is_exp_b = i_b[30:23]; 
assign is_frac_b = i_b[22:0]; 
assign is_mant_b = {1'b1,is_frac_b};

wire is_zero_a; 
wire is_inf_a; 
wire is_nan_a;

assign is_zero_a = (is_exp_a == 8'h00); 
assign is_inf_a = (is_exp_a == 8'hFF && is_frac_a == 0); 
assign is_nan_a = (is_exp_a == 8'hFF && is_frac_a != 0); 

wire is_zero_b; 
wire is_inf_b; 
wire is_nan_b; 

assign is_zero_b = (is_exp_b == 8'h00); 
assign is_inf_b = (is_exp_b == 8'hFF && is_frac_b == 0); 
assign is_nan_b = (is_exp_b == 8'hFF && is_frac_b != 0); 

//sign 
wire is_sign_r = is_sign_a ^ is_sign_b; 

//exponent 
wire [9:0] is_exponent_r = is_exp_a + is_exp_b; 

// Special cases 
wire is_invalid = (is_zero_a && is_inf_b) || (is_zero_b && is_inf_a); 
wire is_res_nan = (is_nan_a) || (is_nan_b) || (is_invalid); 
wire is_res_inf = (is_inf_a || is_inf_b) && ~is_res_nan; 
wire is_res_zero = (is_zero_a || is_zero_b) && ~is_res_nan; 

reg ir_s1_valid;
reg ir_s1_sign; 
reg [9:0] ir_s1_exp; 
reg [23:0] ir_s1_mant_a; 
reg [23:0] ir_s1_mant_b; 
reg ir_s1_nan; 
reg ir_s1_inf; 
reg ir_s1_zero; 
reg ir_s1_invalid; 

always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_s1_valid <= 0; 
        ir_s1_sign <= 0; 
        ir_s1_exp <= 0; 
        ir_s1_mant_a <= 0; 
        ir_s1_mant_b <= 0; 
        ir_s1_nan <= 0; 
        ir_s1_inf <= 0; 
        ir_s1_zero <= 0; 
        ir_s1_invalid <= 0; 
    end 
    else begin
        ir_s1_valid <= i_valid; 
        ir_s1_sign <= is_sign_r; 
        ir_s1_exp <= is_exponent_r; 
        ir_s1_mant_a <= is_mant_a; 
        ir_s1_mant_b <= is_mant_b; 
        ir_s1_nan <= is_res_nan; 
        ir_s1_inf <= is_res_inf; 
        ir_s1_zero <= is_res_zero; 
        ir_s1_invalid <= is_invalid; 
    end 
end

wire [47:0] is_product = ir_s1_mant_a * ir_s1_mant_b; 
reg ir_s2_valid;
reg ir_s2_sign; 
reg [9:0] ir_s2_exp; 
reg [47:0] ir_s2_product; 
reg ir_s2_nan; 
reg ir_s2_inf; 
reg ir_s2_zero; 
reg ir_s2_invalid; 
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_s2_valid <= 0; 
        ir_s2_sign <= 0; 
        ir_s2_exp <= 0; 
        ir_s2_product <= 0; 
        ir_s2_nan <= 0; 
        ir_s2_inf <= 0; 
        ir_s2_zero <= 0; 
        ir_s2_invalid <= 0; 
    end 
    else begin 
        ir_s2_valid <= ir_s1_valid; 
        ir_s2_sign <= ir_s1_sign; 
        ir_s2_exp <= ir_s1_exp; 
        ir_s2_product <= is_product;  
        ir_s2_nan <= ir_s1_nan; 
        ir_s2_inf <= ir_s1_inf; 
        ir_s2_zero <= ir_s1_zero; 
        ir_s2_invalid <= ir_s1_invalid; 
    end 
end 

wire is_shift = ir_s2_product[47]; 
reg [23:0] is_mant_norm; 
reg [9:0] is_exp_norm; 
reg is_guard; 
reg is_sticky;

always @(*) begin 
    if (is_shift) begin 
        is_mant_norm = ir_s2_product[47:24]; 
        is_exp_norm = ir_s2_exp + 1;
        is_guard = ir_s2_product[23]; 
        is_sticky = |ir_s2_product[22:0]; 

    end 
    else begin 
        is_mant_norm = ir_s2_product[46:23]; 
        is_exp_norm = ir_s2_exp; 
        is_guard = ir_s2_product[22]; 
        is_sticky = |ir_s2_product[21:0];
    end 
end 
wire is_round_up = is_guard && (is_sticky || is_mant_norm[0]);

wire [24:0] is_mant_rnd = {1'b0, is_mant_norm} + is_round_up; 

reg [23:0] is_mant_final; 
reg [9:0] is_exp_final;
always @(*) begin 
    if (is_mant_rnd[24]) begin 
        is_mant_final = is_mant_rnd[24:1];
        is_exp_final = is_exp_norm + 1; 
    end 
    else begin 
        is_mant_final = is_mant_rnd[23:0]; 
        is_exp_final = is_exp_norm; 
    end 
end 

wire is_overflow  = (is_exp_final >= 10'd382);
wire is_underflow = (is_exp_final <= 10'd127);
wire [9:0] is_exp_out   = is_exp_final - 10'd127; 
//final result
reg [31:0] is_result; 
reg is_flag_ovf;
reg is_flag_unf;
reg is_flag_inv;
always @(*) begin 
    is_result = 0; 
    is_flag_ovf = 0;
    is_flag_unf = 0;
    is_flag_inv = 0;
    if (ir_s2_nan) begin 
        is_result = 32'h7FC00000; 
        is_flag_inv = ir_s2_invalid;
    end 
    else if (ir_s2_inf) begin 
        is_result = {ir_s2_sign, 8'hFF, 23'd0}; 
    end 
    else if (ir_s2_zero) begin 
        is_result = {ir_s2_sign, 31'd0}; 
    end 
    else if (is_overflow) begin 
        is_result = {ir_s2_sign, 8'hFF, 23'd0}; 
        is_flag_ovf = 1; 
    end 
    else if (is_underflow) begin 
        is_result = {ir_s2_sign, 31'd0}; 
        is_flag_unf = 1;
    end 
    else begin 
        is_result = {ir_s2_sign, is_exp_out[7:0], is_mant_final[22:0]}; 
    end 
end 

always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        o_valid <= 0; 
        o_result <= 0; 
        o_flag_overflow <= 0; 
        o_flag_underflow <= 0; 
        o_flag_invalid <= 0;
    end  
    else begin 
        o_valid <= ir_s2_valid; 
        o_result <= is_result; 
        o_flag_overflow <= is_flag_ovf && ir_s2_valid; 
        o_flag_underflow <= is_flag_unf && ir_s2_valid; 
        o_flag_invalid <= is_flag_inv && ir_s2_valid; 
    end 
end 
endmodule 

