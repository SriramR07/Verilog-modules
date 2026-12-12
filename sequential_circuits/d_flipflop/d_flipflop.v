module d_flipflop(
    input wire rst, 
    input wire clk, 
    input wire D,
    output reg Q, 
    output wire Qbar
); 
always @(posedge clk) begin 
    if (rst) begin 
        Q<=1'b0; 
    end
    else begin 
        Q<=D; 
    end 
end
assign Qbar=~Q; 
endmodule 
