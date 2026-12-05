module basic_gates_tb;
reg a,b; 
wire And,Or,Not,Nand,Nor,Xor,Xnor; 
basic_gates dut(a,b,And,Or,Not,Nand,Nor,Xor,Xnor); 
initial begin 
    $dumpfile("dump.vcd");
    $dumpvars(0, basic_gates_tb); 
    a=0; b=0; #10;
    a=0; b=1; #10;
    a=1; b=0; #10;
    a=1; b=1; #10;
    $finish; 

end 
endmodule 