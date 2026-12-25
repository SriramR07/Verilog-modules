module dma_controller #(parameter AW = 32, 
  parameter DW = 32, 
  parameter LW = 16
) ( 
    input clk, 
    input rst_n,
    output o_irq, 
    input [4:0] i_reg_addr, 
    input [DW-1:0] i_reg_wdata, 
    output reg [DW-1:0] o_reg_rdata, 
    input i_reg_write, 
    input i_reg_valid, 
    output reg [AW-1:0] o_mem_addr, 
    output [DW-1:0] o_mem_wdata, 
    input [DW-1:0] i_mem_rdata, 
    output o_mem_write, 
    output o_mem_valid, 
    input i_mem_ready, 
    input i_mem_error
); 
localparam [4:0] SRC_ADDR = 5'h00,
  DST_ADDR = 5'h04, 
  LENGTH = 5'h08, 
  CONTROL = 5'h0C, 
  STATUS = 5'h10; 
reg [AW-1:0] ir_src_addr; 
reg [AW-1:0] ir_dst_addr; 
reg [LW-1:0] ir_length; 
reg [1:0] ir_control; 
// write 
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_src_addr<=0; 
        ir_dst_addr<=0; 
        ir_length<=0; 
        ir_control<=0; 
    end
    else if ((ir_state == IDLE) && ir_control[0]) begin 
        ir_control[0] <= 0; 
    end
    else if (i_reg_write && i_reg_valid && !is_busy) begin 
        case(i_reg_addr) 
        SRC_ADDR : ir_src_addr<=i_reg_wdata; 
        DST_ADDR : ir_dst_addr<=i_reg_wdata; 
        LENGTH : ir_length<=i_reg_wdata[LW-1:0]; 
        CONTROL : ir_control<=i_reg_wdata[1:0]; 
        default : ;
        endcase
    end 
end
// read 
always @(*) begin 
    o_reg_rdata=0;
    case (i_reg_addr) 
    SRC_ADDR : o_reg_rdata = ir_src_addr; 
    DST_ADDR : o_reg_rdata = ir_dst_addr; 
    LENGTH : o_reg_rdata = ir_length;
    CONTROL : o_reg_rdata = ir_control[1:0]; 
    STATUS : o_reg_rdata = ir_status[2:0]; 
    default : o_reg_rdata = 0; 
    endcase 
end 
//FSMs 
localparam [2:0] IDLE = 3'd0, 
  READ = 3'd1, 
  WRITE = 3'd2, 
  UPDATE = 3'd3, 
  DONE = 3'd4, 
  ERROR = 3'd5;
reg [2:0] ir_state, ir_next_state; 
reg [LW-1:0] ir_words_left; 
wire is_status_clr;
assign is_status_clr = i_reg_valid && i_reg_write && (i_reg_addr == STATUS);

always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_state<=IDLE; 
    end 
    else begin 
        ir_state<=ir_next_state;
    end  
end

always @(*) begin 
    ir_next_state = ir_state; 
    case (ir_state) 
    IDLE : begin 
        if (ir_control[0]==1 && (ir_length!=0)) begin 
            ir_next_state = READ; 
        end 
    end 
    READ : begin 
        if (i_mem_error) begin 
            ir_next_state = ERROR; 
        end 
        else if (i_mem_ready) begin 
            ir_next_state = WRITE; 
        end 
    end 
    WRITE : begin 
        if (i_mem_error) begin 
            ir_next_state = ERROR; 
        end 
        else if (i_mem_ready) begin 
            ir_next_state = UPDATE;
        end 
    end 
    UPDATE : begin 
        if (ir_words_left == 1) begin 
            ir_next_state = DONE; 
        end 
        else begin 
            ir_next_state = READ; 
        end 
    end 
    DONE : begin 
        if (is_status_clr) begin 
            ir_next_state = IDLE; 
        end 
    end 
    ERROR : begin 
        if (is_status_clr) begin 
            ir_next_state = IDLE; 
        end 
    end 
    default : ir_next_state = IDLE;
endcase 
end 

wire is_xfer_start ; 
assign is_xfer_start = ((ir_state == IDLE) && (ir_control[0]==1) && (ir_length!=0));  
//counters
reg [AW-1:0] ir_cur_src; 
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_cur_src<=0;
    end 
    else if (is_xfer_start) begin 
        ir_cur_src<=ir_src_addr; 
    end 
    else if (ir_state == UPDATE) begin 
        ir_cur_src <= ir_cur_src + (DW/8); 
    end 
end 
reg [AW-1:0] ir_cur_dst;
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_cur_dst<=0;
    end 
    else if (is_xfer_start) begin 
        ir_cur_dst<=ir_dst_addr; 
    end 
    else if (ir_state == UPDATE) begin 
        ir_cur_dst <= ir_cur_dst + (DW/8); 
    end 
end 
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_words_left <= 0; 
    end 
    else if (is_xfer_start) begin 
        ir_words_left <= ir_length;
    end 
    else if (ir_state == UPDATE) begin 
        ir_words_left<= ir_words_left - 1; 
    end 
end 
reg [DW-1:0] ir_data; 
always @(posedge clk or negedge rst_n) begin 
    if (!rst_n) begin 
        ir_data<=0;
    end 
    else if (ir_state == READ && i_mem_ready) begin 
        ir_data <= i_mem_rdata; 
    end 
end 

//STATUS bits 
wire [2:0] ir_status;
wire is_busy; 
assign ir_status[0] = ((ir_state == READ) || (ir_state == WRITE) || (ir_state == UPDATE));
assign ir_status[1] = (ir_state == DONE); 
assign ir_status[2] = (ir_state == ERROR); 
assign is_busy = ir_status[0]; 

//Outputs 
assign o_mem_valid = (ir_state == READ) || (ir_state == WRITE); 
assign o_mem_write = (ir_state == WRITE); 
always @(*) begin 
    if (ir_state == WRITE) begin 
        o_mem_addr = ir_cur_dst; 
    end 
    else begin 
        o_mem_addr = ir_cur_src; 
    end 
end 

assign o_mem_wdata = ir_data; 
assign o_irq = ((ir_state == DONE) || (ir_state == ERROR)) && (ir_control[1]); 
endmodule 
