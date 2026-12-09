module mux4to1(
    input i0, i1, i2, i3,
    input [1:0] sel,
    output y
); 
assign y = (~sel[1] & ~sel[0] & i0) |
        (~sel[1] &  sel[0] & i1) |
        ( sel[1] & ~sel[0] & i2) |
        ( sel[1] &  sel[0] & i3);
endmodule