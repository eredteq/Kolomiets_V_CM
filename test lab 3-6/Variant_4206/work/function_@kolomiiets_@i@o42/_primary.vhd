library verilog;
use verilog.vl_types.all;
entity function_Kolomiiets_IO42 is
    port(
        student_id      : in     vl_logic_vector(15 downto 0);
        F               : out    vl_logic_vector(7 downto 0);
        S               : out    vl_logic;
        Z               : out    vl_logic;
        V               : out    vl_logic;
        C               : out    vl_logic
    );
end function_Kolomiiets_IO42;
