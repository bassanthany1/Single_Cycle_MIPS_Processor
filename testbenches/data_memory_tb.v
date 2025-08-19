module data_memory_tb;

    // Inputs
    reg [31:0] A;
    reg [31:0] wd;
    reg clk,rst;
    reg we;

    // Outputs
    wire [31:0] rd;
    wire [15:0] test_value;

    // Instantiate the Unit Under Test (UUT)
    data_memory uut (
        .A(A),
        .wd(wd),
        .clk(clk),
        .we(we),
        .rst(rst),
        .rd(rd),
        .test_value(test_value)
    );

    // Clock generation
    always begin
        clk = 0; #5;
        clk = 1; #5;
    end

    initial begin
        // Initialize Inputs
        A = 32'h00000000; wd = 32'hDEADBEEF; we = 1'b0; rst=1'b1;
        #10;
        rst= 1'b0;
        // Write to memory address 0
        we = 1'b1;
        #10;
        
        // Change the address and data for a new write
        A = 32'h00000004; wd = 32'hCAFEBABE;
        #10;

        // Disable write enable and try reading from address 0
        we = 1'b0;
        A = 32'h00000000;
        #10;
        
        // Read from the next address
        A = 32'h00000004;
        #10;

        // Check the test value
        $display("Test Value: %h", test_value);

        $stop; // Stop the simulation
    end
      
endmodule
