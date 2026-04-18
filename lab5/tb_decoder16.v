`timescale 1ns / 1ps

// Testbench dlia 4-rozriadnoho deshyfratora
module tb_decoder16;

    // Rehistry dlia podachi syhnaliv na vkhid
    reg [3:0] A;
    
    // Providnyky dlia zchytuvannia vykhodu
    wire [15:0] Y;

    // Instantsiiuvannia moduli (pidkliuchennia)
    decoder16 uut (
        .A(A),
        .Y(Y)
    );

    // Zminna dlia tsyklu
    integer i;

    initial begin
        // Vyvid shapky tablytsi u konsol
        $display("Time\t A(bin)\t A(dec)\t Y(bin)");
        
        // Vidslidkovuvannia zmin syhnaliv
        $monitor("%0t\t %b\t %0d\t %b", $time, A, A, Y);

        // Perebir usikh 16 kombinatsii vkhidnoho syhnalu
        for (i = 0; i < 16; i = i + 1) begin
            A = i;
            #1; // Zatrymka 10 nanosekund
        end

        // Zavershennia symuliatsii
        $finish;
    end

endmodule