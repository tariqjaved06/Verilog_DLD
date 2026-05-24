
module pulse_counter
   #(
    parameter N=20, // number of bits in counter
              M=1000000 // mod-M
   )
   (clk, reset, max_tick, cout);
   
    input clk, reset;
    output max_tick;
    output  [N-1:0] cout;

   //signal declaration
   reg [N-1:0] cs;
   wire [N-1:0] ns;


   // CS logic
   always @(posedge clk, posedge reset)
      if (reset)
        cs <= 0;
      else
         cs <= ns;

   // next-state logic
   assign ns = (cs ==(M - 1)) ? 0 : cs + 1;
   // output logic
   assign cout = cs;
   assign max_tick = (cs ==(M - 1)) ? 1'b1 : 1'b0;

endmodule