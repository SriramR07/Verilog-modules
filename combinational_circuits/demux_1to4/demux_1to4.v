module demux_1to4 (
    input  wire       d,
    input  wire [1:0] sel,
    output wire [3:0] y
);
    assign y[0] = d & ~sel[1] & ~sel[0];
    assign y[1] = d & ~sel[1] &  sel[0];
    assign y[2] = d &  sel[1] & ~sel[0];
    assign y[3] = d &  sel[1] &  sel[0];
endmodule 
