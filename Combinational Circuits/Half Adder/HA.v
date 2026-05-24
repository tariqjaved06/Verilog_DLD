module HA_bitwise(
    input A,
    input B,
    output Sum,
    output Cout
);
    
    assign Sum = A ^ B;
    assign Cout = A & B;
    
endmodule