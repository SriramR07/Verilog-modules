module mod10_counter( 
    input clk, 
    input rst, 
    input en, 
    output reg [3:0] count
); 
always @(posedge clk) begin 
    if (rst) begin 
        count<=4'b0; 
    end
    else if (en) begin 
        count<=count+1; 
        if (count==4'd9) begin 
            count<=4'd0; 
        end
    end 
end
endmodule
