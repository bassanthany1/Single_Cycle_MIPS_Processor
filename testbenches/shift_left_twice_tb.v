module shift_left_twice_tb();


    parameter width1 = 32;
    parameter width2 = 32;
    reg [width1-1:0] in;
    wire [width2-1:0] out;

    shift_left_twice #(width1, width2) dut (
        .in(in),
        .out(out)  );
    initial begin
        in = 32'b11111111111111111111111111111111; 
        #10;
        $display("Input: %b, Output: %b", in, out);
        in = 32'b11111111111111111111111111111110;  
        #10;
        $display("Input: %b, Output: %b", in, out);
        in = 32'b11111111111111111111111111111100;
        #10;
        $display("Input: %b, Output: %b", in, out);
        $stop;
    end

endmodule
