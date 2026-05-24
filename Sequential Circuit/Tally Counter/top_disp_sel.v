module top_disp_sel (
    input         clk,
    input          rst,
    input          done,          
    input   [3:0]  bcd3, bcd2, bcd1, bcd0,
    output  [3:0]  bcd_disp_out,  
    output  [3:0]  seg_sel_out    
);

    wire        max_tick;
    wire [19:0] cout_unused;
    wire [1:0]  select_w;
    wire [15:0] buf_out;         
    
    pulse_counter #(.N(20), .M(100000)) p_cnt (
        .clk      (clk),
        .reset    (rst),
        .max_tick (max_tick),
        .cout     (cout_unused)
    );

		// 2-bit counter 
    counter_2bit cnt2 (
        .clk       (clk),
        .rst       (rst),
        .count     (max_tick),
        .count_out (select_w)
    );

    // ONE 16-bit controlled buffer
    cntrl_buffer_4bit ctrl_buf (
        .clk  (clk),
        .rst  (rst),
        .load (done),
        .din  ({bcd3, bcd2, bcd1, bcd0}),
        .dout (buf_out)
    );

    // 4-to-1 MUX 
    assign bcd_disp_out = (select_w == 2'b00) ? buf_out[3:0]  :  
                          (select_w == 2'b01) ? buf_out[7:4]  :   
                          (select_w == 2'b10) ? buf_out[11:8] :   
                                                buf_out[15:12];   

    // Digit-select (active-low)
    assign seg_sel_out = (select_w == 2'b00) ? 4'b1110 :
                         (select_w == 2'b01) ? 4'b1101 :
                         (select_w == 2'b10) ? 4'b1011 : 4'b0111;

endmodule