------------------------------------------------------------------------------------------
----- Structural design to Detect a bit vector is Palindrome or not without using Process
----- Arunkarthyk
------------------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity palindrome4_without_process is
    Port (
        x : in  STD_LOGIC_VECTOR(3 downto 0);
        pal : out STD_LOGIC
    );
end palindrome4_without_process;

architecture behavioral of palindrome4_without_process is
begin
		pal <= '1' when (x(3)=x(0) and x(2)=x(1)) else '0';
end behavioral;
