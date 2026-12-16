module updowncounter_4bit( 
    input clk, 
    input rst, 
    input en, 
    input up, 
    output reg [3:0] count
); 
always @(posedge clk) begin 
    if (rst) begin 
        count = 4'd0; 
    end 
    else if (en) begin 
        if (up) begin 
            count<=count+1; 
        end 
        else begin  
            count<=count-1; 
        end
    end
end
endmodule 