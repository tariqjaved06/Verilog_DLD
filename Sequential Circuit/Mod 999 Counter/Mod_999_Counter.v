module mod_999_counter
  #(parameter N = 10, M = 1000)
  (
    input            clk,
    input            reset,
    input            count,
    output [N-1:0]   cout,
    output           max_tick
  );

  reg  [N-1:0] cs;
  wire [N-1:0] ns;

  always @(posedge clk or posedge reset)
    if (reset)
      cs <= 0;
    else
      cs <= ns;

  assign ns = (count == 1'b0) ? cs : ((cs == M - 1) ? 0 : cs + 1);

  assign cout     = cs;
  assign max_tick = (cs == M - 1) ? 1'b1 : 1'b0;

endmodule