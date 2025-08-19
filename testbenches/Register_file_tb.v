module Register_file_tb;

  reg clk,rst;
  reg [4:0] A1, A2, A3;
  reg [31:0] WD3;
  reg WE3;
  wire [31:0] RD1, RD2;

  Register_file uut (
    .clk(clk),
    .rst(rst),
    .A1(A1),
    .A2(A2),
    .A3(A3),
    .WD3(WD3),
    .WE3(WE3),
    .RD1(RD1),
    .RD2(RD2)
  );

  // Clock generation
  always #5 clk = ~clk;

  initial begin
    // Initialize inputs
    clk = 0;
    rst = 1;
    A1 = 0;
    A2 = 0;
    A3 = 0;
    WD3 = 0;
    WE3 = 0;

    // Apply some test cases
    #10;
    rst=0;
    // Test Case 1: Write 32'hAAAA_AAAA to register 5, then read from register 5
    A3 = 5;
    WD3 = 32'hAAAA_AAAA;
    WE3 = 1;   // Enable write
    #10;
    WE3 = 0;   // Disable write

    A1 = 5;    // Read from register 5
    A2 = 5;    // Read from register 5
    #10;
    
    // Test Case 2: Write 32'h5555_5555 to register 10, then read from register 10
    A3 = 10;
    WD3 = 32'h5555_5555;
    WE3 = 1;   // Enable write
    #10;
    WE3 = 0;   // Disable write

    A1 = 10;   // Read from register 10
    A2 = 10;   // Read from register 10
    #10;
    
    // Test Case 3: Read from registers that were not written to (should default to 0)
    A1 = 15;
    A2 = 20;
    #10;
    
    // Finish simulation
    $stop;
  end

endmodule

