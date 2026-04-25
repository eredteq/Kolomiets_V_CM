module tb_Control_Dev;
    reg clk;
    reg reset;
    reg x;
    wire [2:0] MI;

    // Instantsiia modulia
    Control_Dev_Kolomiiets uut (
        .clk(clk),
        .reset(reset),
        .x(x),
        .MI(MI)
    );

    // Heneratsiia kloku (period 10000 dlia vidpovidnosti skrynshotu)
    initial begin
        clk = 0;
        forever #5000 clk = ~clk;
    end

    // Vyvid u konsol vidpovidno do zrazka
    always @(posedge clk) begin
        $strobe("# Time=%0t | State Code=%b | x=%b | MI [Y1 Y2 Y3]=%b", 
                 $time, uut.state, x, MI);
    end

    // Stsenarii testuvannia
    initial begin
        // Pochatkove skydannia
        reset = 1; x = 0;
        #10000;
        
        reset = 0;
        // Tsykl a1 -> a2 -> a3 pry x=0
        #30000 x = 0; 
        
        // Zmina x=1 dlia perekhodu
        #30000 x = 1; 
        
        // Povernennia x=0
        #30000 x = 0;
        
        #20000 $stop; 
    end
endmodule