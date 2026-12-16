module johnson_counter4bit( 
    input clk, 
    input rst,
    output reg q1, 
    output reg q2,
    output reg q3, 
    output reg q4
); 
always @(posedge clk) begin 
    if (rst) begin 
        q1<=1'b0; 
        q2<=1'b0; 
        q3<=1'b0; 
        q4<=1'b0; 
    end
    else begin 
        q1<=~q4; 
        q2<=q1; 
        q3<=q2; 
        q4<=q3; 
    end 
end
endmodule  
