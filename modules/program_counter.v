module program_counter( clk,rst,  PC_IN ,PC_OUT ); //declaration
input clk,rst;
input [31:0] PC_IN;
output reg [31:0] PC_OUT;

always @(posedge clk or posedge rst )  //rising edge clock and negative edge asynchronous reset
 begin
  if(rst)
     PC_OUT<= 32'b0;  //reseting
  else
    PC_OUT<= PC_IN;  //regestring the input
 end

endmodule 