---------------------------------------------------------------------------
-------Structural design of Decoder Test bench file
-------Arunkarthyk
---------------------------------------------------------------------------

library ieee;
use ieee.STD_LOGIC_1164.all;
use ieee.numeric_std.all;

entity decoder_tb is
end decoder_tb;

architecture behavioural_decoder of decoder_tb is

component decoder is
	Port ( 	G1 : in std_logic;
			G2A : in std_logic;
			G2B : in std_logic;
		   inputs: in STD_LOGIC_VECTOR (2 downto 0);
		   outputs: out STD_LOGIC_VECTOR (0 to 7));
end component decoder;

signal  G1 :  std_logic :='0';
signal  G2A :  std_logic :='1';
signal	G2B :  std_logic :='1';
signal  inputs:  STD_LOGIC_VECTOR (2 downto 0) := "000";
signal  outputs:  STD_LOGIC_VECTOR (0 to 7) := x"00"; 

constant t_delay : time := 10 ns;

begin
	
	uut: decoder
	PORT MAP (  G1 => G1,
				G2A => G2A,
				G2B => G2B,
				inputs => inputs,
				outputs => outputs);
				
	stim_p : process
	begin
		wait for t_delay;
		G1 <= '1';
		G2A <= '0';
		G2B <= '0';

			for k in 0 to 7 LOOP
			wait for t_delay;
			inputs <= std_logic_vector(to_unsigned(k, inputs'LENGTH));
			END LOOP;

		G1 <= '1';
		wait for t_delay;
		report "decoder test bench finished";
		wait;
	end process stim_p;
	
end behavioural_decoder;
					



