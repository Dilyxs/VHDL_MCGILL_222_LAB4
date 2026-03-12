library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity firstname_lastname_comparator is
    Port ( A, B         : in  std_logic_vector(3 downto 0);
           AgtBplusOne  : out std_logic;
           AgteBplusOne : out std_logic;
           AltBplusOne  : out std_logic;
           AlteBplusOne : out std_logic;
           AeqBplusOne  : out std_logic;
           overflow     : out std_logic);
end firstname_lastname_comparator;

architecture behavioral of firstname_lastname_comparator is
begin

    compare_proc: process(A, B)
        variable A_uns      : unsigned(4 downto 0); -- 5-bit to handle comparison safely
        variable BplusOne   : unsigned(4 downto 0); -- 5-bit to detect overflow
    begin
        -- Extend to 5 bits so we can detect B+1 overflow
        A_uns    := unsigned('0' & A);
        BplusOne := unsigned('0' & B) + 1;

        -- Default: all outputs off
        AgtBplusOne  <= '0';
        AgteBplusOne <= '0';
        AltBplusOne  <= '0';
        AlteBplusOne <= '0';
        AeqBplusOne  <= '0';
        overflow     <= '0';

        -- Check if B+1 overflows 4 bits (B+1 > 15, i.e., B = 15)
        if BplusOne > 15 then
            overflow <= '1';
            -- All comparison outputs remain 0 (set by defaults above)

        -- No overflow: perform the comparisons
        elsif A_uns > BplusOne then
            AgtBplusOne  <= '1';
            AgteBplusOne <= '1';

        elsif A_uns = BplusOne then
            AgteBplusOne <= '1';
            AlteBplusOne <= '1';
            AeqBplusOne  <= '1';

        else -- A < B+1
            AltBplusOne  <= '1';
            AlteBplusOne <= '1';

        end if;

    end process compare_proc;

end behavioral;
