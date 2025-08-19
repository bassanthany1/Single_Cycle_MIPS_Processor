module alu_decoder (
   input [1:0] ALUOp, 
   input [5:0] funct,
   output reg [2:0] ALUControl 
);

always @(*) begin 
   case(ALUOp)
     2'b00: ALUControl = 3'b010; // ADD operation
     2'b01: ALUControl = 3'b100; //SUB
     2'b10: begin 
       case(funct)
         6'b10_0000: ALUControl = 3'b010; // ADD
         6'b10_0010: ALUControl = 3'b100; // SUB
         6'b10_1010: ALUControl = 3'b110; // slt
         6'b01_1100: ALUControl = 3'b101; // MUL
         default:   ALUControl = 3'b010; // Default to ADD for unknown funct
       endcase
     end  
     default: ALUControl = 3'b010; // Default to ADD for unknown ALUOp
   endcase 
end

endmodule

