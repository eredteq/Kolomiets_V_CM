library verilog;
use verilog.vl_types.all;
entity Adder7bit is
    port(
        A               : in     vl_logic_vector(6 downto 0);
        B               : in     vl_logic_vector(6 downto 0);
        Cin             : in     vl_logic;
        Sum             : out    vl_logic_vector(6 downto 0);
        Cout            : out    vl_logic
    );
end Adder7bit;
