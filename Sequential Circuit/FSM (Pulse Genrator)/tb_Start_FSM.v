module tb_start_FSM();
wire tb_start;
reg tb_clk, tb_rst, tb_ready;

FSM_SD F0(
  .clk_p (tb_clk),
  .rst   (tb_rst),
  .ready (tb_ready),
  .start (tb_start)
);

always #10 tb_clk = ~tb_clk;

initial
begin
  tb_clk  = 1'b0;
  tb_rst  = 1'b1;      // reset ON (HIGH)
  tb_ready = 1'b0;

  #20 tb_rst = 1'b0;   // release reset

  // first ready pulse
  #20 tb_ready = 1'b1;
  #20 tb_ready = 1'b0;
  #40;

  // second ready pulse
  #20 tb_ready = 1'b1;
  #20 tb_ready = 1'b0;
  #40;

  // third ready pulse
  #20 tb_ready = 1'b1;
  #20 tb_ready = 1'b0;
  #40;

  #50 $stop;
end

endmodule