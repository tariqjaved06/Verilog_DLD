module lev_puls_conv(clk, rst_p, level_in, pulse_out);
    // This module performs level to pulse convertor
    input  clk, rst_p, level_in;
    output pulse_out;

    localparam low   = 2'b00;
    localparam pulse = 2'b01;
    localparam high  = 2'b10;

    reg [1:0] c_state, n_state;

    // State Register
    always @(posedge clk or posedge rst_p) begin
        if (rst_p)
            c_state <= 2'd0;
        else
            c_state <= n_state;
    end

    // Next State Logic
    always @(*) begin
        n_state = c_state;
        case (c_state)
            low: begin
                if (level_in)
                    n_state = pulse;
                else
                    n_state = c_state;
            end

            pulse: begin
                if (level_in)
                    n_state = high;
                else
                    n_state = low;
            end

            high: begin
                if (~level_in)
                    n_state = low;
                else
                    n_state = c_state;
            end

            default: n_state = low;
        endcase
    end

    // Output Logic
    assign pulse_out = (c_state == pulse) ? 1'b1 : 1'b0;

endmodule