
module bcd7segment_conditional(A,B,C,D,a,b,c,d,e,f,g);

input A,B,C,D;
output a,b,c,d,e,f,g;

assign a = (A == 1'b1) ? 1'b1 :
           (C == 1'b1) ? 1'b1 :
           ({B,C,D} == 3'b000) ? 1'b1 :
           ({A,B,D} == 3'b011) ? 1'b1 :
           1'b0;
           
assign b = (A == 1'b1) ? 1'b1 :
           ({A,B} == 2'b00) ? 1'b1 :
           ({C,D} == 2'b00) ? 1'b1 :
           ({C,D} == 2'b11) ? 1'b1 :
           1'b0;
           
           
assign c = (A == 1'b1) ? 1'b1 :
           ({A,B} == 2'b01) ? 1'b1 :
           ({B,C} == 2'b00) ? 1'b1 :
           ({A,C,D} == 3'b011) ? 1'b1 :
           1'b0;
           
                     
assign d = (A == 1'b1) ? 1'b1 :
           ({B,C} == 2'b01) ? 1'b1 :
           ({B,C,D} == 3'b000) ? 1'b1 :
           ({B,C,D} == 3'b101) ? 1'b1 :
           ({B,C,D} == 3'b100) ? 1'b1 :
           1'b0;

assign e = ({A,B} == 2'b11) ? 1'b1 :
           ({A,C} == 2'b11) ? 1'b1 :
           ({B,C,D} == 3'b000) ? 1'b1 :
           ({C,D} == 2'b10) ? 1'b1 :
           1'b0;

assign f = (A == 1'b1) ? 1'b1 :
           ({C,D} == 2'b00) ? 1'b1 :
           ({B,C,D} == 3'b101) ? 1'b1 :
           ({B,C,D} == 3'b110) ? 1'b1 :
           1'b0;
assign g = (A == 1'b1) ? 1'b1 :
           ({C,D} == 2'b10) ? 1'b1 :
           ({A,C,D} == 3'b111) ? 1'b1 :
           ({B,C} == 2'b10) ? 1'b1 :
           1'b0;
           
endmodule     