module encoder(
    input d0,d1,d2,d3,
    output V,y0,y1
);

assign V = d0 | d1 | d2 | d3;
assign y0 = d3 | (~d3 & d2);
assign y1 = d3 | (~d3 & ~d2 & d1);

endmodule