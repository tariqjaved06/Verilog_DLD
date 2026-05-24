module pulse_counter_tb();
   // declaration
   localparam T = 20;           // clock period
   localparam W = 20,           // bits
              V = 1000000;      // mod-M

   reg clk, reset;
   wire max_tick;
   wire [W-1:0] cout;

   // uut instantiation
   pulse_counter
   #(.N(W),
     .M(V))
   uut (.clk(clk), .reset(reset), .max_tick(max_tick), .cout(cout));

   // clock ? 20ns period
   always
   begin
      clk = 1'b1;
      #(T/2);
      clk = 1'b0;
      #(T/2);
   end

   // reset for first half cycle
   initial
   begin
      reset = 1'b1;
      #(T/2);
      reset = 1'b0;
   end

   // stimulus
   initial
   begin
      @(negedge reset);      // wait for reset to deassert
      @(negedge clk);        // wait one clock

      wait(max_tick == 1'b1); // wait until counter reaches 999999

      #(10*T);               // wait 200ns more
      $stop;                 // stop simulation
   end

endmodule
