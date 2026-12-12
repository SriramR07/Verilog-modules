module siso( 
    input wire rst, 
    input wire clk,
    input wire sin,
    output wire sout 
); 
reg q1,q2,q3,q4; 
always @(posedge clk) begin
        if (rst) begin
            q1 <= 0; q2 <= 0; q3 <= 0; q4 <= 0;
        end
        else begin
            q1 <= sin;     
            q2 <= q1;     
            q3 <= q2;      
            q4 <= q3;      
        end
    end
assign sout = q4;
endmodule