module mod_999_counter
  #(parameter N = 10, M = 999)
  (
    input           clk,
    input           reset,
    input           count,
    output [N-1:0]  cout,
    output          max_tick
  );

  reg  [N-1:0] cs;
  reg  [N-1:0] ns;   

  // State Register
  always @(posedge clk or posedge reset) begin
    if (reset)
      cs <= 0;
    else
      cs <= ns;
  end

  // Next State Logic
  always @(*) begin
    case (count)
      1'b0: ns = cs;
      1'b1: begin
          if (cs == M - 1)
              ns = 0;
          else
              ns = cs + 1;
      end
    endcase
  end

  // Output Logic
  assign cout     = cs;
  assign max_tick = (cs == M - 1) ? 1'b1 : 1'b0;

endmodule