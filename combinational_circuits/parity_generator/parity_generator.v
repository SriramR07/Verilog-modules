module parity_generator( 
    input wire [7:0] data,
    output wire ep, 
    output wire op
); 
assign ep=^data;
assign op=~ep; 
endmodule 