module adder
#(parameter width=32 )
(
    input [width-1:0] dataa,
    input [width-1:0] datab ,
    output [width-1:0] sum
);
    assign sum = dataa + datab;
endmodule
