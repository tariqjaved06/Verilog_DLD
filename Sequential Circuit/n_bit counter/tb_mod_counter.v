module bin_counter_tb();

   //  declaration
   localparam  T=20; // clock period
   localparam W= 16,
   	      V= 50_000;
   
   reg clk, reset;
   wire max_tick;
   wire [W-1:0] cout;

   // uut instantiation
   gen_mod_counter 
   #(.N(W), // number of bits in counter
     .M(V)) // mod-M
   uut (.clk(clk), .reset(reset), .max_tick(max_tick), .cout(cout));
   

   // clock
   // 20 ns clock running forever
   always
   begin
      clk = 1'b1;
      #(T/2);
      clk = 1'b0;
      #(T/2);
   end
// always #10 clk = ~clk;
   // reset for the first half cycle
   initial
   begin
     reset = 1'b1;
     #(T/2);
     reset = 1'b0;
   end

   // other stimulus
   initial
   begin
      // ==== initial input =====
      @(negedge reset);  // wait reset to deassert
      @(negedge clk);    // wait for one clock
      
      wait(max_tick==1'b1);
      //@(negedge clk);
      
      // ==== absolute delay  ====
      #(10*T);  //  wait for 200 ns
      // ==== stop simulation  ====
      // return to interactive simulation mode
      $stop;
   end
endmodule