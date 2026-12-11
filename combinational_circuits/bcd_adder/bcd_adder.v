module bcd_adder(
    input wire [3:0] a, 
    input wire [3:0] b, 
    input wire cin,
    output reg [3:0] sum, 
    output reg cout
); 
reg [4:0] temp; 
always @(*) begin 
    temp=a+b+cin; 
    if (temp > 9) begin 
        sum=temp+6; 
        cout=1; 
    end 
    else begin 
        sum=temp; 
        cout=0; 
    end 
end
endmodule 
