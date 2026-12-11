module cla_4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire [3:0] G, P;
    wire [4:0] c;

    assign G = a & b;      
    assign P = a ^ b;     
    assign c[0] = cin;
    assign c[1] = G[0]
                | (P[0] & c[0]);
    assign c[2] = G[1]
                | (P[1] & G[0])
                | (P[1] & P[0] & c[0]);
    assign c[3] = G[2]
                | (P[2] & G[1])
                | (P[2] & P[1] & G[0])
                | (P[2] & P[1] & P[0] & c[0]);
    assign c[4] = G[3]
                | (P[3] & G[2])
                | (P[3] & P[2] & G[1])
                | (P[3] & P[2] & P[1] & G[0])
                | (P[3] & P[2] & P[1] & P[0] & c[0]);
    assign sum  = P ^ c[3:0];
    assign cout = c[4];
endmodule