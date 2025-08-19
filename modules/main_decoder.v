module main_decoder (
   input [5:0] opcode, 
   output reg [1:0] ALUOp, 
   output reg jump, MemWrite, RegWrite, RegDst, ALUSrc, MemtoReg, Branch
);

always @(*) begin 
   case (opcode)
      6'b100011 : begin // lw
         jump = 1'b0;
         ALUOp = 2'b00; 
         MemWrite = 1'b0;
         RegWrite = 1'b1; 
         RegDst = 1'b0;
         ALUSrc = 1'b1;
         MemtoReg = 1'b1;
         Branch = 1'b0;
      end 
      6'b101011 : begin // sw
         jump = 1'b0;
         ALUOp = 2'b00; 
         MemWrite = 1'b1;
         RegWrite = 1'b0; 
         RegDst = 1'b0;
         ALUSrc = 1'b1;
         MemtoReg = 1'b1; // Irrelevant, but typically set to 0
         Branch = 1'b0;
      end
      6'b000000 : begin // R-type
         jump = 1'b0;
         ALUOp = 2'b10; 
         MemWrite = 1'b0;
         RegWrite = 1'b1; 
         RegDst = 1'b1;
         ALUSrc = 1'b0;
         MemtoReg = 1'b0;
         Branch = 1'b0;
      end
      6'b001000 : begin // addi
         jump = 1'b0;
         ALUOp = 2'b00; 
         MemWrite = 1'b0;
         RegWrite = 1'b1; 
         RegDst = 1'b0;
         ALUSrc = 1'b1;
         MemtoReg = 1'b0;
         Branch = 1'b0;
      end
      6'b000100 : begin // beq
         jump = 1'b0;
         ALUOp = 2'b01; 
         MemWrite = 1'b0;
         RegWrite = 1'b0; 
         RegDst = 1'b0;
         ALUSrc = 1'b0;
         MemtoReg = 1'b0;
         Branch = 1'b1;
      end
      6'b000010 : begin // j
         jump = 1'b1;
         ALUOp = 2'b00; 
         MemWrite = 1'b0;
         RegWrite = 1'b0; 
         RegDst = 1'b0;
         ALUSrc = 1'b0;
         MemtoReg = 1'b0;
         Branch = 1'b0;
      end
      default : begin 
         jump = 1'b0;
         ALUOp = 2'b00; 
         MemWrite = 1'b0;
         RegWrite = 1'b0; 
         RegDst = 1'b0;
         ALUSrc = 1'b0;
         MemtoReg = 1'b0;
         Branch = 1'b0;
      end
   endcase
end 

endmodule
