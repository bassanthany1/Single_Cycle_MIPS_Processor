module Control_Unit_tb;

    // Inputs
    reg [5:0] opcode;
    reg [5:0] funct;

    // Outputs
    wire jump;
    wire MemWrite;
    wire RegWrite;
    wire RegDst;
    wire ALUSrc;
    wire MemtoReg;
    wire Branch;
    wire [2:0] ALUControl;

    control_unit uut (
        .opcode(opcode),
        .funct(funct),
        .jump(jump),
        .MemWrite(MemWrite),
        .RegWrite(RegWrite),
        .RegDst(RegDst),
        .ALUSrc(ALUSrc),
        .MemtoReg(MemtoReg),
        .Branch(Branch),
        .ALUControl(ALUControl)
    );

    initial begin
        // Initialize Inputs
        opcode = 6'b000000; funct = 6'b100000; // R-type (add)
        #20;
        
        opcode = 6'b100011; funct = 6'b000000; // lw
        #20;
        
        opcode = 6'b101011; funct = 6'b000000; // sw
        #20;
        
        opcode = 6'b000100; funct = 6'b000000; // beq
        #20;
        
        opcode = 6'b000010; funct = 6'b000000; // jump (j)
        #20;
        
        opcode = 6'b001000; funct = 6'b000000; // addi
        #20;

        $stop; // Stop the simulation
    end
      
endmodule

