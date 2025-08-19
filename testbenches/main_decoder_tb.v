module main_decoder_tb;
reg [5:0]opcode ;
wire [1:0]ALUOp ;
wire jump , MemWrite , RegWrite , RegDst , ALUSrc , MemtoReg , Branch ;

main_decoder m1(
   opcode , 
   ALUOp , 
    jump , MemWrite , RegWrite , RegDst , ALUSrc , MemtoReg , Branch 
);

initial 
begin
  opcode=6'b100011; 
  #10   
  opcode=6'b101011;    
  #10
  opcode=6'b000010 ;   
  #10
  opcode=6'b000100 ;   
  #10
  opcode=6'b110000 ;   
  #10
 $stop;


end
endmodule 
