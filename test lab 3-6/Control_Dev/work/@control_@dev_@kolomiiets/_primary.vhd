library verilog;
use verilog.vl_types.all;
entity Control_Dev_Kolomiiets is
    generic(
        a1              : vl_logic_vector(0 to 1) := (Hi0, Hi0);
        a2              : vl_logic_vector(0 to 1) := (Hi0, Hi1);
        a3              : vl_logic_vector(0 to 1) := (Hi1, Hi0)
    );
    port(
        clk             : in     vl_logic;
        reset           : in     vl_logic;
        x               : in     vl_logic;
        MI              : out    vl_logic_vector(2 downto 0)
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of a1 : constant is 1;
    attribute mti_svvh_generic_type of a2 : constant is 1;
    attribute mti_svvh_generic_type of a3 : constant is 1;
end Control_Dev_Kolomiiets;
