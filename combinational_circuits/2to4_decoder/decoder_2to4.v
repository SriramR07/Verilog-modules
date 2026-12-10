module decoder_2to4( 
    input wire a0, 
    input wire a1,
    input wire en, 
    output wire y0, 
    output wire y1,
    output wire y2,
    output wire y3
); 
assign y0=en&~a0&~a1; 
assign y1=en&a0&~a1; 
assign y2=en&a1&~a0; 
assign y3=en&a1&a0; 
endmodule 