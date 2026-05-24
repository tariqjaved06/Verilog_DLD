module cntrl_buffer_4bit(clk, rst, load, din, dout);

input clk, rst, load;
input [3:0] din;

output [3:0] dout;

reg [3:0] ns, cs;

//CSL 
always@(negedge clk, posedge rst)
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