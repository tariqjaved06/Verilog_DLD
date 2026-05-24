module encoder_tb;
    reg d0, d1, d2, d3;
    wire V, y0, y1;
    
    encoder uut (
        .d0(d0),
        .d1(d1),
        .d2(d2),
        .d3(d3),
        .V(V),
        .y0(y0),
        .y1(y1)
    );
    
    initial begin
        $display("d3 d2 d1 d0 | V y1 y0");
        $display("-------------|---------");
        $monitor("%b  %b  %b  %b  |  %b  %b  %b", 
                 d3, d2, d1, d0, V, y1, y0);
        
        {d3, d2, d1, d0} = 4'b0000; #10;
        {d3, d2, d1, d0} = 4'b0001; #10;
        {d3, d2, d1, d0} = 4'b0010; #10;
        {d3, d2, d1, d0} = 4'b0011; #10;
        {d3, d2, d1, d0} = 4'b0100; #10;
        {d3, d2, d1, d0} = 4'b0101; #10;
        {d3, d2, d1, d0} = 4'b0110; #10;
        {d3, d2, d1, d0} = 4'b0111; #10;
        {d3, d2, d1, d0} = 4'b1000; #10;
        {d3, d2, d1, d0} = 4'b1001; #10;
        {d3, d2, d1, d0} = 4'b1010; #10;
        {d3, d2, d1, d0} = 4'b1011; #10;
        {d3, d2, d1, d0} = 4'b1100; #10;
        {d3, d2, d1, d0} = 4'b1101; #10;
        {d3, d2, d1, d0} = 4'b1110; #10;
        {d3, d2, d1, d0} = 4'b1111; #10;
        
    end
endmodule