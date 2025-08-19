
module data_memory #(parameter WIDTH=32 , DEPTH =8) (
    input [WIDTH-1:0] wd,
    input [DEPTH-1:0] A,  // address input
    input clk, we, rst,
    output reg [WIDTH-1:0] rd,
    output reg [WIDTH/2-1:0] test_value
);
    reg [WIDTH-1:0] memory [0:2**DEPTH-1];
    integer i;

    // Synchronous writing and reset
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            // Initialize memory to zero on reset
            for (i = 0; i < 2**DEPTH-1 ; i = i + 1) begin
                memory[i] <= 32'b0;
            end
        end else if (we) begin
            // Write data to memory if write enable is high
            memory[A] <= wd;
        end
    end

    // Asynchronous reading
    always @(*) begin
        rd = memory[A];            // Read data from specified address
        test_value = memory[32'd0];   // Always read from address 0 for test_value
    end

endmodule

