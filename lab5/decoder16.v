// 4-rozriadnyi deshyfrator (Potochnyi opys)
module decoder16 (
    input wire [3:0] A,   // 4-rozriadnyi vkhid
    output wire [15:0] Y  // 16-rozriadnyi vykhid
);

    // Invertovani syhnaly dlia zruchnosti
    wire not_A3 = ~A[3];
    wire not_A2 = ~A[2];
    wire not_A1 = ~A[1];
    wire not_A0 = ~A[0];

    // Lohichni rivniannia dlia kozhnoho z 16 vykhodiv
    assign Y[0]  = not_A3 & not_A2 & not_A1 & not_A0; // Nabir 0
    assign Y[1]  = not_A3 & not_A2 & not_A1 & A[0];   // Nabir 1
    assign Y[2]  = not_A3 & not_A2 & A[1]   & not_A0; // Nabir 2
    assign Y[3]  = not_A3 & not_A2 & A[1]   & A[0];   // Nabir 3
    
    assign Y[4]  = not_A3 & A[2]   & not_A1 & not_A0; // Nabir 4
    assign Y[5]  = not_A3 & A[2]   & not_A1 & A[0];   // Nabir 5
    assign Y[6]  = not_A3 & A[2]   & A[1]   & not_A0; // Nabir 6
    assign Y[7]  = not_A3 & A[2]   & A[1]   & A[0];   // Nabir 7
    
    assign Y[8]  = A[3]   & not_A2 & not_A1 & not_A0; // Nabir 8
    assign Y[9]  = A[3]   & not_A2 & not_A1 & A[0];   // Nabir 9
    assign Y[10] = A[3]   & not_A2 & A[1]   & not_A0; // Nabir 10
    assign Y[11] = A[3]   & not_A2 & A[1]   & A[0];   // Nabir 11
    
    assign Y[12] = A[3]   & A[2]   & not_A1 & not_A0; // Nabir 12
    assign Y[13] = A[3]   & A[2]   & not_A1 & A[0];   // Nabir 13
    assign Y[14] = A[3]   & A[2]   & A[1]   & not_A0; // Nabir 14
    assign Y[15] = A[3]   & A[2]   & A[1]   & A[0];   // Nabir 15

endmodule