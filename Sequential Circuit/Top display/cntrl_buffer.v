module cntrl_buffer_4bit(clk, rst, load, din, dout);

input clk, rst, load;
input [15:0] din;

output [15:0] dout;

reg [15:0] ns, cs;

//CSL 
always@(posedge clk, posedge rst)
begin
	if(rst)
		cs<=0;
	else
		cs<=ns;
end

//NSL
always@(*)
begin
ns=(load)?din:cs;
end
//opl
assign dout=cs;

endmodule