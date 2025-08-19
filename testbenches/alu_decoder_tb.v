module alu_decoder_tb();
reg [1:0]ALUOp;
reg [5:0] funct;
wire [2:0] ALUControl;
alu_decoder a1(
   ALUOp , 
   funct ,
    ALUControl 
);
initial 
begin
 ALUOp= 2'b00; funct=6'bxxxxxx; //out=010
 #10
ALUOp= 2'b01; funct=6'bxxxxxx;  //out=100
 #10
ALUOp= 2'b10; funct=6'b100000;  //out=010
 #10 
ALUOp= 2'b10; funct=6'b100010;  //out=100
 #10
ALUOp= 2'b11; funct=6'b000000;  //out=010
 #10
 $stop;

end
endmodule 