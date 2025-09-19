-------------------------------------------------------------
----- Moving Light Test bench file
----- Arunkarthyk
-------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity movinglight_tb is
end movinglight_tb;

architecture Behavioral of movinglight_tb is
COMPONENT movinglight is
Port ( clk : in STD_LOGIC;
	   btnd : in STD_LOGIC;
	   btnl : in STD_LOGIC;
	   btnc : in STD_LOGIC;
	   btnr : in STD_LOGIC;
	   switch : in STD_LOGIC_VECTOR (7 downto 0);
	   led : out STD_LOGIC_VECTOR (7 downto 0));
end COMPONENT movinglight;

SIGNAL clk : STD_LOGIC;
SIGNAL btnd : STD_LOGIC := '0';
SIGNAL btnl : STD_LOGIC := '0';
SIGNAL btnc : STD_LOGIC := '0';
SIGNAL btnr : STD_LOGIC := '0';
SIGNAL switch : STD_LOGIC_VECTOR (7 downto 0) := x"03" ;
SIGNAL led : STD_LOGIC_VECTOR (7 downto 0) := x"00";

CONSTANT clk_period :time := 10 ns;

begin
uut : movinglight

PORT MAP ( clk => clk ,
		   btnd => btnd,
		   btnl => btnl,
		   btnc => btnc,
		   btnr => btnr,
		   switch => switch,
		   led => led);
		   
clk_gen : PROCESS

BEGIN
	WAIT for clk_period / 2;
	clk <= '1';
	WAIT for clk_period / 2;
	clk <= '0';
END PROCESS clk_gen;

stim_p : PROCESS
BEGIN
	WAIT for clk_period* 24  ;
	btnl <= '1';
	WAIT for clk_period * 24 ;
	btnl <= '0';
	WAIT for clk_period * 24 ;
	btnr <= '1';
	WAIT for clk_period* 24 ;
	btnr <= '0';
	WAIT for clk_period * 24 ;
	btnc <= '1';
	WAIT for clk_period* 24 ;
	btnc <= '0';
	switch <= x"A0";
	WAIT for clk_period * 24  ;
	btnd <= '1';
	WAIT for clk_period* 24 ;
	btnd <= '0';
	WAIT;
END PROCESS stim_p;
end Behavioral;