library verilog;
use verilog.vl_types.all;
entity Adder6bit is
    port(
        A               : in     vl_logic_vector(5 downto 0);
        B               : in     vl_logic_vector(5 downto 0);
        Cin             : in     vl_logic;
        Sum             : out    vl_logic_vector(5 downto 0);
        Cout            : out    vl_logic
    );
end Adder6bit;
