module instruction_memory_tb;

reg [31:0] A;
 wire  [31:0] RD;
instruction_memory ww( A, RD ); 

initial begin
  A=32'b00000000000000000000000000001100;
  #10
  A=32'b00000000000000000000000000000100;
  #10
  A=32'b00000000000000000000000000011100;
  #10
$stop;

end
endmodule 