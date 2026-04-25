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

    // Heneratsiia kloku
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Monitorynh syhnaliv u konsoli
    initial begin
        $display("Time\t Reset\t x\t MI (State)");
        $display("-----------------------------------");
        // Monitor vidstezhuie zminy syhnaliv avtomatychno
        $monitor("%0t\t %b\t %b\t %b", $time, reset, x, MI);
    end

    // Stsenarii testuvannia
    initial begin
        // Pochatkove skydannia (Reset)
        reset = 1; x = 0;
        #15 reset = 0;
        $display("\n--- Reset zniato. Tsykl a1 -> a2 -> a3 pry x=0 ---");
        
        // Perevirka tsyklu pry x=0
        #30; 
        
        $display("\n--- Zmina x=1 dlia perekhodu a3 -> a2 ---");
        x = 1; 
        
        #50;
        $display("\nTestuvannia zaversheno.");
        $stop; 
    end
endmodule