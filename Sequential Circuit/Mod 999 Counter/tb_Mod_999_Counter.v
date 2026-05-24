
module tb_mod_999_counter;

  reg        tb_clk, tb_reset, tb_count;
  wire [9:0] tb_cout;
  wire       tb_max_tick;

  mod_999_counter C0 (
    .clk      (tb_clk),
    .reset    (tb_reset),        .count    (tb_count),
    .cout     (tb_cout),
    .max_tick (tb_max_tick)
  );

  always #10 tb_clk = ~tb_clk;

  initial begin
    tb_clk   = 1'b0;
    tb_reset = 1'b0;
    tb_count = 1'b0;

    #10 tb_reset = 1'b1;
    #10 tb_reset = 1'b0;
    #20 tb_count = 1'b1;   
    #20000 tb_count = 1'b0;        
    #100 $stop;
  end

endmodule