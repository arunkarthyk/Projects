---------------------------------------------------------------------------
-------Behavioural design of Decoder
-------Arunkarthyk
---------------------------------------------------------------------------
library ieee;
use ieee.STD_LOGIC_1164.all;

entity decoder is
	Port ( G1 : in std_logic;
			G2A : in std_logic;
			G2B : in std_logic;
		   inputs: in STD_LOGIC_VECTOR (2 downto 0);
		   outputs: out STD_LOGIC_VECTOR (0 to 7));
end decoder;

architecture behavioural_decoder of decoder is


SIGNAL yout : STD_LOGIC_VECTOR(7 downto 0);
SIGNAL enable : std_logic;

begin

enable <= G1 and NOT G2A and NOT G2B;
	
	
		with inputs select
			yout <= "01111111" when "000",
					"10111111" when "001",
					"11011111" when "010",
					"11101111" when "011",
					"11110111" when "100",
					"11111011" when "101",
					"11111101" when "110",
					"11111110" when "111",
					"--------" when others;
					
		outputs <= yout WHEN enable ='1' else "11111111";
	
	end behavioural_decoder;
					



