`timescale 1ns/1ps
module tb_Adder6bit;

reg [5:0] A, B;
reg Cin;
wire [5:0] Sum;
wire Cout;


Adder6bit uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    
    $display("Time       A        B        Cin | Sum      Cout");
    
    $monitor("%4d ns    %6b   %6b   %1b   | %6b   %1b", $time, A, B, Cin, Sum, Cout);
    
    A = 6'b000001; B = 6'b000010; Cin = 0; #10;
    A = 6'b001111; B = 6'b000001; Cin = 0; #10;
    A = 6'b111111; B = 6'b000001; Cin = 1; #10;
    A = 6'b101010; B = 6'b010101; Cin = 1; #10;
    
    $finish;
end

endmodule