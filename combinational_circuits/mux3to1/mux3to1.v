module mux3to1 (
    input  wire       d0,
    input  wire       d1,
    input  wire       d2,
    input  wire [1:0] sel,
    output reg        y
);
always @(*) begin
    case (sel)
        2'b00:   y = d0;
        2'b01:   y = d1;
        2'b10:   y = d2;
        default: y = 1'b0;    // sel = 11 is unused, so output 0
    endcase
end
endmodule