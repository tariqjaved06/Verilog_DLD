module tb_cntrl_buffer;

reg clk, rst, load;
reg [3:0]din;
wire [3:0] dout;

cntrl_buffer_4bit CB0(clk, rst, load, din, dout);

always #5 clk=~clk;

initial
begin
clk=1'b0; rst=1'b0; load=1'b0; din=4'b1111;

#40 rst=1'b1;
#5 rst=1'b0;

#20 load=1'b1;
#20 load=1'b0;
#100 din=4'b1001; load=1'b1;
#20 load=1'b0;
#100 din=4'b0000;

#40 $stop;
end

endmodule
