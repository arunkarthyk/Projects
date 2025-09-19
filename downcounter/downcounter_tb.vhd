---------------------------------------------------------------------------
----- 3 bit Down Counter Test bench file
----- Arunkarthyk
---------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

ENTITY downcounter_tb is
END downcounter_tb;

ARCHITECTURE behavioral of downcounter_tb is
COMPONENT downcounter is
           PORT ( clk : in std_logic;
				  count : out std_logic_vector (2 downto 0));
END COMPONENT downcounter;

SIGNAL clk : std_logic := '0';
SIGNAL count : std_logic_vector (2 downto 0) :="000";


CONSTANT clk_period : time := 10 ns;

BEGIN
uut : downcounter
PORT MAP ( clk => clk,
          count=> count );
         
clk_p : PROCESS
BEGIN
clk <= '0';
wait for clk_period/2;
clk <= '1';
wait for clk_period/2;
END PROCESS clk_p;

END behavioral;