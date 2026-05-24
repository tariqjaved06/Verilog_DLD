module bcd7seg (
    input  wire [3:0] bcd_in,
    output reg  [6:0] seg7_out
);
 
    always @(*) begin
        case (bcd_in)
            4'd0: seg7_out = 7'b1000000; // 0
            4'd1: seg7_out = 7'b1111001; // 1
            4'd2: seg7_out = 7'b0100100; // 2
            4'd3: seg7_out = 7'b0110000; // 3
            4'd4: seg7_out = 7'b0011001; // 4
            4'd5: seg7_out = 7'b0010010; // 5
            4'd6: seg7_out = 7'b0000010; // 6
            4'd7: seg7_out = 7'b1111000; // 7
            4'd8: seg7_out = 7'b0000000; // 8
            4'd9: seg7_out = 7'b0010000; // 9
            default: seg7_out = 7'b1111111; // blank (all OFF)
        endcase
    end
 
endmodule
 