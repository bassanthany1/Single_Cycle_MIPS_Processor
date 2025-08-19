module Register_file #(parameter WIDTH = 32 , DEPTH = 5) (
    input clk,
    input rst,
    input [DEPTH-1:0] A1,    // instruction[25:21]
    input [DEPTH-1:0] A2,    // instruction[20:16]
    input [DEPTH-1:0] A3,    // write register address
    input WE3,         // write enable signal 
    input [WIDTH-1:0] WD3,  // write data
    output reg [WIDTH-1:0] RD1, // read data from A1
    output reg [WIDTH-1:0] RD2  // read data from A2
);

    // Register file array
    reg [WIDTH-1:0] registers [0:2**DEPTH-1];
    integer i;
    // Synchronous write and reset
    always @(posedge clk or posedge rst ) begin
        if (rst) begin
            // Reset all registers to zero
              for (i = 0; i < 2**DEPTH; i = i + 1) begin
                registers[i] <= 32'd0;
            end
        end else begin
            if (WE3) begin
                registers[A3] <= WD3;  // Write data to register A3
            end else registers[A3] = registers[A3];
        end
    end

    // Asynchronous read
    always @(*) begin
        RD1 = registers[A1];  // Read data from register A1
        RD2 = registers[A2];  // Read data from register A2
    end

endmodule
