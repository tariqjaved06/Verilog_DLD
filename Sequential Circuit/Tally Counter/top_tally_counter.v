// top_tally_counter.v
module top_tally_counter
  #(parameter N = 10, M = 1000)
  (
    input          count_btn,
    input          clk,
    input          rst,
    output  [6:0]  seg7_out,
    output  [3:0]  seg_select
  );

  wire        count_w;
  wire        start_w;
  wire        ready_w;
  wire        done_tick_w;
  wire [9:0]  bin_w;
  wire [3:0]  bcd3_w, bcd2_w, bcd1_w, bcd0_w;
  wire [3:0]  bcd_disp_w;

  // 1) Push-button: sync -> debounce -> level-to-pulse
  top_button top_btn (
    .btn_in (count_btn),
    .clk    (clk),
    .rst_p  (rst),
    .p_out  (count_w)
  );

  // 2) MOD-999 tally counter
  mod_999_counter #(.N(N), .M(M)) tally_counter (
    .clk      (clk),
    .reset    (rst),
    .count    (count_w),
    .cout     (bin_w),
    .max_tick ()
  );

  // 3) Start FSM
  FSM_SD sd_fsm (
    .clk   (clk),
    .rst   (rst),
    .ready (ready_w),
    .start (start_w)
  );

  // 4) Binary-to-BCD converter
  bin2bcd bcd_conv (
    .clk       (clk),
    .reset     (rst),
    .start     (start_w),
    .bin       (bin_w),
    .ready     (ready_w),
    .done_tick (done_tick_w),
    .bcd3      (bcd3_w),
    .bcd2      (bcd2_w),
    .bcd1      (bcd1_w),
    .bcd0      (bcd0_w)
  );

  // 5) Display select: buffer + 2-bit counter + 4-to-1 mux
  top_disp_sel disp (
    .clk         (clk),
    .rst         (rst),
    .done        (done_tick_w),
    .bcd3        (bcd3_w),
    .bcd2        (bcd2_w),
    .bcd1        (bcd1_w),
    .bcd0        (bcd0_w),
    .bcd_disp_out(bcd_disp_w),
    .seg_sel_out (seg_select)
  );

  // 6) BCD7-segment decoder 
  bcd7seg seg_dec (
    .bcd_in  (bcd_disp_w),
    .seg7_out(seg7_out)
  );

endmodule