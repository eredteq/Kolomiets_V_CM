`timescale 1ns / 1ps

module Control_Dev_Kolomiiets(
    input wire clk,       // Vkhidnyi taktovyi syhnal
    input wire reset,     // Syhnal skydannia
    input wire x,         // Lohichna umova
    output reg [2:0] MI   // Mikrounstruktsiia [Y1 Y2 Y3]
);

    // Oholoshennia staniv (Avtomat Mura)
    parameter a1 = 2'b00, a2 = 2'b01, a3 = 2'b10;
    reg [1:0] current_state, next_state;

    // Blok lohiky perekhodiv (Kombinatsiina lohika)
    always @(*) begin
        case (current_state)
            a1: begin
                next_state = a2; // Bezumovnyi perekhid v a2
            end
            a2: begin
                next_state = a3; // Bezumovnyi perekhid v a3
            end
            a3: begin
                if (x) 
                    next_state = a2; // Yakshcho x=1, povertaiemos v a2
                else   
                    next_state = a1; // Yakshcho x=0, perekhid v pochatkovyi stan a1
            end
            default: next_state = a1;
        endcase
    end

    // Blok vykhodiv (Zalezhat tilky vid stanu)
    always @(*) begin
        case (current_state)
            a1:      MI = 3'b010; // Stan a1: aktyvnyi Y2
            a2:      MI = 3'b100; // Stan a2: aktyvnyi Y1
            a3:      MI = 3'b011; // Stan a3: aktyvni Y2 ta Y3
            default: MI = 3'b000;
        endcase
    end

    // Rehistr stanu (Poslidovna lohika)
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= a1; // Skydannia v pochatkovyi stan
        else
            current_state <= next_state; // Perekhid u nastupnyi stan po frontu clk
    end

endmodule