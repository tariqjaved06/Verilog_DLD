      
       
module tb_bcd7seg_conditional;

reg tb_A, tb_B , tb_C , tb_D;
wire tb_a , tb_b , tb_c , tb_d , tb_e , tb_f , tb_g;


bcd7segment_conditional bcd(.A(tb_A),.B(tb_B),.C(tb_C),.D(tb_D),.a(tb_a),.b(tb_b) , .c(tb_c) , .d(tb_d) , .e(tb_e) , .f(tb_f) , .g(tb_g));

initial
begin
tb_A=1'b0; tb_B=1'b0; tb_C = 1'b0 ; tb_D = 1'b0; 

#10 tb_A=1'b0; tb_B=1'b0; tb_C = 1'b0 ; tb_D = 1'b1; 

#10 tb_A=1'b0; tb_B=1'b0; tb_C = 1'b1 ; tb_D = 1'b0; 

#10 tb_A=1'b0; tb_B=1'b0; tb_C = 1'b1 ; tb_D = 1'b1; 

#10 tb_A=1'b0; tb_B=1'b1; tb_C = 1'b0 ; tb_D = 1'b0; 

#10 tb_A=1'b0; tb_B=1'b1; tb_C = 1'b0 ; tb_D = 1'b1;  

#10 tb_A=1'b0; tb_B=1'b1; tb_C = 1'b1 ; tb_D = 1'b0;  

#10 tb_A=1'b0; tb_B=1'b1; tb_C = 1'b1 ; tb_D = 1'b1;  

#10 tb_A=1'b0; tb_B=1'b1; tb_C = 1'b1 ; tb_D = 1'b1; 

#10 tb_A=1'b1; tb_B=1'b0; tb_C = 1'b0 ; tb_D = 1'b0; 

#10 tb_A=1'b1; tb_B=1'b0; tb_C = 1'b0 ; tb_D = 1'b1; 

#10 tb_A=1'b1; tb_B=1'b0; tb_C = 1'b1 ; tb_D = 1'b0; 

#10 tb_A=1'b1; tb_B=1'b0; tb_C = 1'b1 ; tb_D = 1'b1; 

#10 tb_A=1'b1; tb_B=1'b1; tb_C = 1'b0 ; tb_D = 1'b0; 

#10 tb_A=1'b1; tb_B=1'b1; tb_C = 1'b0 ; tb_D = 1'b1; 

#10 tb_A=1'b1; tb_B=1'b1; tb_C = 1'b1 ; tb_D = 1'b0; 

#10 tb_A=1'b1; tb_B=1'b1; tb_C = 1'b1 ; tb_D = 1'b1; 


end

initial
begin
$monitor($time," A=%b, B=%b, C=%b, D=%b , a=%b, b=%b, c=%b, d=%b , e=%b, f=%b, g=%b",tb_A, tb_B , tb_C , tb_D ,tb_a, tb_b, tb_c, tb_d , tb_e , tb_f , tb_g);
#150 $stop;
end
endmodule