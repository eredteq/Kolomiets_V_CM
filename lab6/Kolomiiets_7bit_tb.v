`timescale 1ns/1ps
module tb_Adder7bit;

reg [6:0] A, B;
reg Cin;
wire [6:0] Sum;
wire Cout;

Adder7bit uut (
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin
    
    $display("Time       A         B         Cin | Sum       Cout");
    
    $monitor("%4d ns    %7b   %7b   %1b   | %7b   %1b", $time, A, B, Cin, Sum, Cout);
    
    A = 7'b0000001; B = 7'b0000010; Cin = 0; #10; // 1 + 2 + 0 = 3
    A = 7'b0001111; B = 7'b0000001; Cin = 0; #10; // 15 + 1 + 0 = 16
    A = 7'b1111111; B = 7'b0000001; Cin = 1; #10; // 127 + 1 + 1 = 129 (Sum = 1, Cout = 1)
    A = 7'b1010101; B = 7'b0101010; Cin = 1; #10; // 85 + 42 + 1 = 128 (Sum = 0, Cout = 1)
    
    $finish;
end

endmodule