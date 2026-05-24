module FSM_SD(clk_p, rst, ready, start);
input rst, clk_p, ready;
output start;

localparam s0 = 1'b0;   // IDLE
localparam s1 = 1'b1;   // START

reg cs, ns;
reg start;

// CSR ? active HIGH reset
always @(posedge clk_p or posedge rst)
begin
  if (rst)              // rst=1 means reset ON
    cs <= 1'b0;
  else
    cs <= ns;
end

// NSL
always @(*)
begin
  ns = cs;
  case(cs)
    s0:
    begin
      if (ready)
        ns = s1;        
      else
        ns = s0;       
    end
    s1:
    begin
      ns = s0;         
    end
  endcase
end

// OFL
always @(cs)
begin
  if (cs == s1)
    start = 1'b1;
  else
    start = 1'b0;
end

endmodule
