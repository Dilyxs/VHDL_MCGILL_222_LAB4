library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bcd_adder_behavioral is
port(
    A : in std_logic_vector(3 downto 0);
    B : in std_logic_vector(3 downto 0);
    S : out std_logic_vector(3 downto 0);
    C : out std_logic
);
end bcd_adder_behavioral;

architecture behavioral of bcd_adder_behavioral is

signal Z : unsigned(4 downto 0);

begin

Z <= unsigned('0' & A) + unsigned('0' & B);

S <= std_logic_vector(Z(3 downto 0)) when Z <= 9 else std_logic_vector(Z(3 downto 0) + 6);

C <= '0' when Z <= 9 else '1';

end behavioral;
