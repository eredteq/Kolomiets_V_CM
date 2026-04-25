`timescale 1ns / 1ps

module tb_function_Kolomiiets_IO42;
    reg [15:0] student_id;
    wire [7:0] F;
    wire S, Z, V, C;

    // Initsializatsiia modulia
    function_Kolomiiets_IO42 uut (
        .student_id(student_id), 
        .F(F), 
        .S(S), 
        .Z(Z), 
        .V(V), 
        .C(C)
    );

    initial begin
        // Vstanovliuiemo nomer kvytka 4206
        // U 16-bitnomu vyhliadi: 0001 0000 0110 1110
        student_id = 16'd4206;

        #10; // Ochikuvannia stabilizatsii syhnaliv

        $display("--- Rezultaty modeliuvannia ---");
        $display("Vkhid (ID): %d (Binary: %b)", student_id, student_id);
        $display("R1 (Senior): %d (Binary: %b)", uut.R1, uut.R1);
        $display("R2 (Junior): %d (Binary: %b)", uut.R2, uut.R2);
        $display("------------------------------");
        $display("Suma (R1+R2): %d", uut.sum_res);
        $display("Zsuv (2*R2): %d", uut.shifted_R2);
        $display("Rezultat F: %d (Binary: %b)", F, F);
        $display("------------------------------");
        $display("Flags: S=%b, Z=%b, V=%b, C=%b", S, Z, V, C);
        
        if (Z == 0) 
            $display("Vysnovok: Rezultat ne dorivniuie nuliu (Z=0).");
        else
            $display("Vysnovok: Rezultat dorivniuie nuliu (Z=1).");
            
        $finish;
    end
endmodule