module mux4 #(parameter width=32)(
   input [width-1:0] mux_in_a , mux_in_b ,
   input mux_sel ,
   output [width-1:0] mux_out 
); 
  assign mux_out= mux_sel? mux_in_b : mux_in_a ;  
endmodule 