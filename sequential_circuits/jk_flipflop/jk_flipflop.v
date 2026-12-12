module jk_flipflop( 
    input wire rst, 
    input wire clk, 
    input wire J,
    input wire K, 
    output reg Q, 
    output wire Qbar
); 
always @(posedge clk) begin 
    if (rst) begin 
        Q<=1'b0; 
    end 
    else begin 
        Q<=((J&~Q)|(~K&Q)); 
    end 
end
assign Qbar=~Q;
endmodule 
