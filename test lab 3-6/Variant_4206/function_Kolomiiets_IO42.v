module function_Kolomiiets_IO42 (
    input [15:0] student_id, // Nomer kvytka (4206)
    output [7:0] F,          // Rezultat funktsii
    output reg S,            // Sign flag (znak)
    output reg Z,            // Zero flag (nul)
    output reg V,            // Overflow flag (perepovnennia)
    output reg C             // Carry flag (perenos)
);

    wire [7:0] R1;
    wire [7:0] R2;
    wire [7:0] sum_res;
    wire [7:0] shifted_R2;
    wire [8:0] temp_sum; // Dlia rozrakhunku perenosu (Carry)

    // 2. Formuvannia arhumentiv R1 ta R2
    assign R1 = student_id[15:8]; // Starsha chastyna
    assign R2 = student_id[7:0];  // Molodsha chastyna

    // 3. Operatsiia dodavannia: X1 + X2
    assign temp_sum = {1'b0, R1} + {1'b0, R2};
    assign sum_res = R1 + R2;

    // Operatsiia zsuvu: 2*X2 (Lohichnyi zsuv vlivo)
    assign shifted_R2 = R2 << 1;

    // Finalna funktsiia: F = (R1 + R2) & (2 * R2)
    assign F = sum_res & shifted_R2;

    // Formuvannia oznak (Flags) pislia operatsii dodavannia
    always @(*) begin
        S = sum_res[7];              // Starshyi rozriad - znakovyi
        Z = (F == 8'b0);             // Oznaka rivnosti rezultatu F nuliu
        C = temp_sum[8];             // Perenos za mezhi 8 rozriadiv
        
        // Overflow (V): vynykaie, yakshcho znaky dodankiv odnakovi, 
        // a znak sumy vidrizniaietsia vid nykh.
        V = (R1[7] == R2[7]) && (sum_res[7] != R1[7]);
    end

endmodule