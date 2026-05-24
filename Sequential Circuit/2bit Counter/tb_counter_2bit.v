`timescale 1ns/1ps

module tb_counter;

    reg tb_clk, tb_rst, tb_count;
    wire [1:0] tb_count_out;

    // Instantiate DUT
    counter_2bit C0 (
        .clk(tb_clk),
        .rst(tb_rst),
        .count(tb_count),
        .count_out(tb_count_out)
    );

    // Clock generation
    always #10 tb_clk = ~tb_clk;

    // Stimulus
    initial begin
        tb_clk   = 1'b0;
        tb_rst   = 1'b0;
        tb_count = 1'b0;

        #10 tb_rst = 1'b1;   // assert reset
        #10 tb_rst = 1'b0;   // deassert reset

        #20 tb_count = 1'b1; // enable counting
        #400 tb_count = 1'b0; // disable counting
        #100 $stop;
    end

endmodule
