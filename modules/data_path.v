module data_path #(parameter WIDTH = 32 )(
    input clk, rst,
    input [WIDTH-1:0] ReadData, instr ,
    input [2:0] ALUControl, 
    input Jump, PCSrc, MemtoReg, ALUSrc, RegDst, RegWrite,
    output [WIDTH-1:0] ALUout , PC , WriteData ,
    output zero 
);
wire [4:0] WriteReg ; 
wire [WIDTH-1:0] Result, SrcA , SrcB , ALUResult, Signimm , ShiftResult , PCin, PCPlus4, PCBranch, Mux3out ;

Register_file RF (.clk(clk),.rst(rst),.A1(instr[25:21]),.A2(instr[20:16]),.A3(WriteReg),.WE3(RegWrite),
.WD3(Result),.RD1(SrcA),.RD2(WriteData) );

alu ALU (.srcA(SrcA), .srcB(SrcB), .ALUControl(ALUControl), .ALUResult(ALUResult), .zero(zero));

mux4 #(.width(5)) MUX0 (.mux_in_a(instr[20:16]),.mux_in_b(instr[15:11]),.mux_sel(RegDst),.mux_out(WriteReg));

sign_extend SE (.in (instr[15:0]), .out(Signimm) ) ;

mux4 #(.width(WIDTH)) MUX1 (.mux_in_a(WriteData), .mux_in_b(Signimm), .mux_sel(ALUSrc), .mux_out(SrcB) );

mux4 #(.width(WIDTH)) MUX2 (.mux_in_a(ALUResult), .mux_in_b(ReadData), .mux_sel(MemtoReg), .mux_out(Result) );

shift_left_twice #(.WIDTH(WIDTH)) SLT (.in(Signimm),.out(ShiftResult));

program_counter Program_counter (.clk(clk),.rst(rst), .PC_IN(PCin) , .PC_OUT(PC));

adder #(.width(WIDTH) ) adder0 (.dataa(PC),.datab(32'd4) ,.sum(PCPlus4) );

adder #(.width(WIDTH) ) adder1 (.dataa(PCPlus4),.datab(ShiftResult), .sum(PCBranch) );

mux4 #(.width(WIDTH)) MUX3 (.mux_in_a(PCPlus4), .mux_in_b(PCBranch), .mux_sel(PCSrc), .mux_out(Mux3out));

mux4 #(.width(WIDTH)) MUX4 (.mux_in_a(Mux3out),.mux_in_b({PCPlus4[31:28],instr[25:0],2'b00}),.mux_sel(Jump), .mux_out(PCin) );

endmodule