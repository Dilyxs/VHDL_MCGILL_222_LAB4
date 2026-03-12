library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity firstname_lastname_wrapper is
    Port ( A, B           : in  std_logic_vector(3 downto 0);
           decoded_A      : out std_logic_vector(6 downto 0);
           decoded_B      : out std_logic_vector(6 downto 0);
           decoded_AplusB : out std_logic_vector(13 downto 0));
end firstname_lastname_wrapper;

architecture structural of firstname_lastname_wrapper is

    -- Component: seven segment decoder
    component seven_segment_decoder is
        port ( code         : in  std_logic_vector(3 downto 0);
               segments_out : out std_logic_vector(6 downto 0));
    end component;

    -- Component: BCD adder (from previous assignment)
    component bcd_adder_behavioral is
        port ( A : in  std_logic_vector(3 downto 0);
               B : in  std_logic_vector(3 downto 0);
               S : out std_logic_vector(3 downto 0);
               C : out std_logic);
    end component;

    -- Internal signals for the adder outputs
    signal sum_ones : std_logic_vector(3 downto 0); -- ones digit of A+B
    signal carry    : std_logic;                     -- carry out
    signal sum_tens : std_logic_vector(3 downto 0); -- tens digit (0 or 1)

begin

    -- Instantiate the BCD adder
    adder_inst: bcd_adder_behavioral
        port map (
            A => A,
            B => B,
            S => sum_ones,
            C => carry
        );

    -- Tens digit is simply the carry bit, padded with zeros
    -- Max BCD sum = 9 + 9 = 18, so tens digit is 0 or 1
    sum_tens <= "000" & carry;

    -- Decoder for input A (displayed on one 7-segment LED)
    dec_A: seven_segment_decoder
        port map (
            code         => A,
            segments_out => decoded_A
        );

    -- Decoder for input B (displayed on one 7-segment LED)
    dec_B: seven_segment_decoder
        port map (
            code         => B,
            segments_out => decoded_B
        );

    -- Decoder for the ones digit of A+B (lower 7 bits of decoded_AplusB)
    dec_sum_ones: seven_segment_decoder
        port map (
            code         => sum_ones,
            segments_out => decoded_AplusB(6 downto 0)
        );

    -- Decoder for the tens digit of A+B (upper 7 bits of decoded_AplusB)
    dec_sum_tens: seven_segment_decoder
        port map (
            code         => sum_tens,
            segments_out => decoded_AplusB(13 downto 7)
        );

end structural;
