module decoder_3to8 (
    input  wire       en,
    input  wire [2:0] a,
    output wire [7:0] y
); 
decoder_2to4 low (
        .en(en & ~a[2]),
        .a0(a[0]),
        .a1(a[1]),
        .y0(y[0]),
        .y1(y[1]),
        .y2(y[2]),
        .y3(y[3])
); 

decoder_2to4 high (
        .en(en & a[2]),
        .a0(a[0]),
        .a1(a[1]),
        .y0(y[4]),
        .y1(y[5]),
        .y2(y[6]),
        .y3(y[7])
); 
endmodule 
 
