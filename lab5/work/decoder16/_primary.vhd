library verilog;
use verilog.vl_types.all;
entity decoder16 is
    port(
        A               : in     vl_logic_vector(3 downto 0);
        Y               : out    vl_logic_vector(15 downto 0)
    );
end decoder16;
