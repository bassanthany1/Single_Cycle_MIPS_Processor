module instruction_memory#(parameter WIDTH=32, DEPTH= 8 )( A,RD ); 
 
 input [WIDTH-1:0] A;
 output reg [WIDTH-1:0] RD ;

reg [WIDTH-1:0] memory [0:2**DEPTH-1];  //store 256 instructions each with 32 bits
integer i;
initial begin
 /**********Greatest Common Divisor: (hex format)****************/
/* memory[0]= 32'h00008020 ;
memory[1]= 32'h20100078 ; 
memory[2]= 32'h00008820 ;
memory[3]= 32'h201100B4 ; 
memory[4]= 32'h00009020 ;
memory[5]= 32'h12110006 ;
memory[6]= 32'h0211482A ;
memory[7]= 32'h11200002 ;
memory[8]= 32'h02308822 ;
memory[9]= 32'h08000005 ;
memory[10]= 32'h02118022 ;
memory[11]= 32'h08000005 ;
memory[12]= 32'h00109020 ;
memory[13]= 32'hAC120000 ; */
 

memory[0]=32'h00008020 ;
memory[1]=32'h20100007 ;
memory[2]=32'h00008820 ;
memory[3]=32'h20110001 ;
memory[4]=32'h12000003 ;
memory[5]=32'h0230881C ;
memory[6]=32'h2210FFFF ;
memory[7]=32'h08000004 ;
memory[8]=32'hAC110000 ;

end

/* initial begin
   
	  $readmemh("D:/Engineering/digital/Final_MIPS/program3.hex", memory);

 end
  
  */
 always @(*) 
   begin
     RD = memory[A>>2];
   end
endmodule