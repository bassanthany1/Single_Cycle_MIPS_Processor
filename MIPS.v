module MIPS #(parameter WIDTH=32) (
    input clk, rst, 
    output [WIDTH/2-1:0] test_value 
);

wire [WIDTH-1:0] instr ;
wire zero ;
wire jump ,MemtoReg , MemWrite ,PCSrc ,ALUSrc ,  RegWrite , RegDst ;
wire [2:0] ALUControl ;
wire [WIDTH-1:0] ReadData ;
wire [WIDTH-1:0] ALUout, PC, WriteData;

control_unit CU (
    .opcode(instr[31:26]) ,
    .funct(instr[5:0]) ,
    .zero(zero) ,
    .jump(jump) ,
    .MemtoReg(MemtoReg) ,
    .MemWrite(MemWrite) ,
    .PCSrc(PCSrc) ,
    .ALUSrc(ALUSrc) ,
     .RegWrite(RegWrite) , 
     .RegDst(RegDst) ,  
    .ALUControl(ALUControl)
    );

data_path DP (
    .clk(clk), 
    .rst(rst),
    .ReadData(ReadData), 
    .instr(instr) ,
    .ALUControl(ALUControl), 
    .Jump(jump),
    .PCSrc(PCSrc), 
    .MemtoReg(MemtoReg), 
    .ALUSrc(ALUSrc), 
    .RegDst(RegDst), 
    .RegWrite(RegWrite),
    .ALUout(ALUout) , 
    .PC(PC) , 
    .WriteData(WriteData) ,
    .zero(zero)
    ); 

instruction_memory IR( 
        .A(PC),
        .RD(instr)
         );

data_memory DM (
        .wd(WriteData),
        .A(ALUout),
        .clk(clk), 
        .we(MemWrite), 
        .rst(rst),
        .rd(ReadData),
        .test_value(test_value)
    );

endmodule 