module basic_gates( 
    input a,b,
    output And,Or,Not,Nand,Nor,Xor,Xnor
);
    assign And=a&b;
    assign Or=a|b;
    assign Not=~a; 
    assign Nand=~(a&b);
    assign Nor=~(a|b); 
    assign Xor=a^b;
    assign Xnor=~(a^b);
endmodule 