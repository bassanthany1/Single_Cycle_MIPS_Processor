module MIPS_TOP_tb;
reg clk;
reg rst;
wire [15:0] test_value;

 MIPS uut (clk,rst,test_value);

	initial begin 
		clk = 0;
		forever begin
			#5 clk=~clk;
		end
	end 
	initial begin 
        rst=1'b1; #10  rst=1'b0;
		#1000 $finish;
	end
endmodule









