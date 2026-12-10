module comp1( 
    input wire a,
    input wire b, 
    output wire gt,
    output wire eq, 
    output wire lt
);
assign gt=a&~b; 
assign eq=(~a&~b)|(a&b);
assign lt=~a&b; 
endmodule 