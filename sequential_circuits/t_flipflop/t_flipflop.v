module t_flipflop( 
    input wire rst, 
    input wire clk, 
    input wire T,
    output reg Q,
    output wire Qbar
); 
always @(posedge clk) begin 
    if (rst) begin 
        Q<=1'b0; 
    end 
    else begin 
        Q<=((~T&Q)|(T&~Q)); 
    end 
end 
assign Qbar=~Q;
endmodule