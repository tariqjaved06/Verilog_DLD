module counter_2bit (
    input count,       // enable signal
    input clk,         // clock
    input rst,         // reset
    output [1:0] count_out // output
);

    reg [1:0] cs;      // current state
    wire [1:0] ns;     // next state

    // Next State Logic
    assign ns = (count == 1) ? cs + 1 : cs;

    // Current State Logic
    always @(posedge clk or posedge rst) 
	 begin
        if (rst)
            cs <= 2'b00;       // reset to 0
        else
            cs <= ns;          // update state
    end

    // Output Logic
    assign count_out = cs;

endmodule

