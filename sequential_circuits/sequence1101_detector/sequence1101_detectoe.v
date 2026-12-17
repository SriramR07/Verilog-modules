module sequence1101_detector( 
    input rst, 
    input clk, 
    input x, 
    output y 
); 
localparam [2:0] S0 = 3'b000, S1=3'b001, S2=3'b010, S3=3'b011, S4=3'b100; 
reg [2:0] state, next_state; 
always @(posedge clk) begin 
    if (rst) begin 
        state<=S0; 
    end
    else begin 
        state<=next_state; 
    end 
end 
always @(*) begin 
    next_state=state; 
    case (state) 
    S0: begin 
        if (x) begin 
            next_state=S1;
        end 
        else begin 
            next_state=S0; 
        end
    end
    S1: begin 
        if (x) begin 
            next_state=S2; 
        end 
        else begin 
            next_state=S0; 
        end 
    end 
    S2: begin 
        if (x) begin 
            next_state=S2; 
        end 
        else begin 
            next_state=S3; 
        end 
    end 
    S3: begin 
        if (x) begin 
            next_state=S4; 
        end 
        else begin 
            next_state=S0; 
        end 
    end 
    S4: begin 
        if (x) begin 
            next_state=S2; 
        end 
        else begin 
            next_state=S0; 
        end 
    end 
    default: begin 
        next_state=S0;
    end 
    endcase 
end 
assign y=(state==S4); 
endmodule 
