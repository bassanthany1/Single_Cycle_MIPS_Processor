module control_unit (   
	 input [5:0] opcode , funct ,
	 input zero ,
    output  jump ,MemtoReg , MemWrite ,PCSrc ,ALUSrc ,  RegWrite , RegDst ,  
    output  [2:0] ALUControl  
);
  wire Branch ;
  wire [1:0] ALUOp;
  assign PCSrc = zero & Branch; 
	main_decoder u0(
		.opcode(opcode),
		.ALUOp(ALUOp),
		.jump(jump) ,
		.MemWrite(MemWrite) ,
		.RegWrite(RegWrite) ,
		.RegDst(RegDst) ,
		.ALUSrc(ALUSrc) ,
		.MemtoReg(MemtoReg) ,
		.Branch(Branch)
	);
	alu_decoder u1(
		.ALUOp(ALUOp),
		.funct(funct),
		.ALUControl(ALUControl)
	);
 
endmodule 
