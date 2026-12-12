module piso (
    input  wire clk,
    input  wire rst,
    input  wire load,
    input  wire d1, d2, d3, d4,     
    output wire sout
);
reg q1, q2, q3, q4;
always @(posedge clk) begin
    if (rst) begin
            q1 <= 0; q2 <= 0; q3 <= 0; q4 <= 0;
    end
    else if (load) begin        
        q1 <= d1;
        q2 <= d2;
        q3 <= d3;
        q4 <= d4;
    end
    else begin                  
        q1 <= 1'b0;             
        q2 <= q1;
        q3 <= q2;
        q4 <= q3;
    end
end
assign sout = q4;             
endmodule