module FA_bitwise(
    input A,
    input B,
    input Cin,
    output Sum,
    output Cout
);
    
    // Sum = A XOR B XOR Cin
    assign Sum = A ^ B ^ Cin;
    
    // Carry = AB + BC + AC
    assign Cout = (A & B) | (B & Cin) | (A & Cin);
    
endmodule