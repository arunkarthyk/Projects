---------------------------------------------------------------------
----- Structural design to Detect a bit vector is Palindrome or not 
----- Arunkarthyk
---------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity palindrome4 is
    Port (
        x : in  STD_LOGIC_VECTOR(3 downto 0);
        pal : out STD_LOGIC
    );
end palindrome4;

architecture behavioral of palindrome4 is
begin
    process(x)
    begin
        -- Palindrome if first bit = last bit, and second = third
        if (x(3) = x(0)) and (x(2) = x(1)) then
            pal <= '1';
        else
            pal <= '0';
        end if;
    end process;
end behavioral;
