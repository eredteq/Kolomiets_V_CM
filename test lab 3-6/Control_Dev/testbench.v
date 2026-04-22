module tb_Control_Dev;
    reg clk;
    reg reset;
    reg x;
    wire [2:0] MI;

    // Instantiatsiia modulia
    Control_Dev_Kolomiiets uut (
        .clk(clk),
        .reset(reset),
        .x(x),
        .MI(MI)
    );

    // Heneratsiia kloku
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Stsenarii testuvannia
    initial begin
        // Pochatkove skydannia
        reset = 1; x = 0;
        #15 reset = 0;
        
        // Perevirka tsiklu a1 -> a2 -> a3 -> a1 pry x=0
        #30 x = 0; 
        
        // Perevirka perekhodu a3 -> a2 pry x=1
        #30 x = 1; 
        
        #50 $stop; // Zavershennia symuliatsii
    end
endmodule