module HA_bitwise_tb;
    reg A, B;
    wire Sum, Cout;
    
    HA_bitwise Ha1 (
        .A(A),       
        .B(B),        
        .Sum(Sum),    
        .Cout(Cout)  
    );
    
    initial begin
   
        $monitor("Time=%0t: A=%b, B=%b, Sum=%b, Cout=%b", $time, A, B, Sum, Cout);
        
       
        A = 0; B = 0; #10;
        A = 0; B = 1; #10;
        A = 1; B = 0; #10;
        A = 1; B = 1; #10;
        
       end
endmodule