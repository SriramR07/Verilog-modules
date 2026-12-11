module priority_encoder(
    input wire [7:0] d,
    output reg [2:0] y
); 
always @(*) begin 
    y=3'd0; 
    if (d[7]) begin 
        y=3'd7; 
    end 
    else if (d[6]) begin 
        y=3'd6; 
    end
    else if (d[5]) begin 
        y=3'd5; 
    end 
    else if (d[4]) begin 
        y=3'd4; 
    end 
    else if (d[3]) begin 
        y=3'd3; 
    end 
    else if (d[2]) begin 
        y=3'd2; 
    end 
    else if (d[1]) begin 
        y=3'd1; 
    end 
end 
endmodule
