----------------------------------------------------------------------------------------------------------
----- Structural design to Detect a bit vector is Palindrome or not without using Process Test bench file
----- Arunkarthyk
----------------------------------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity palindrome4_without_process_tb is
end palindrome4_without_process_tb;

architecture sim of palindrome4_without_process_tb is
    -- Signals to connect with UUT
    signal x_tb : STD_LOGIC_VECTOR(3 downto 0);
    signal pal_tb : STD_LOGIC;
    
    -- Component declaration (UUT)
    component palindrome4_without_process is
        Port (
            x : in  STD_LOGIC_VECTOR(3 downto 0);
            pal : out STD_LOGIC
        );
    end component;
begin
    -- Instantiate the UUT
    uut: palindrome4_without_process
        port map (
            x => x_tb,
            pal => pal_tb
        );

    -- Stimulus process
    stim_proc: process
    begin
        -- Test some known cases
        x_tb <= "1001"; wait for 10 ns; -- palindrome
        x_tb <= "0110"; wait for 10 ns; -- palindrome
        x_tb <= "1010"; wait for 10 ns; -- not palindrome
        x_tb <= "1111"; wait for 10 ns; -- palindrome
        x_tb <= "0001"; wait for 10 ns; -- not palindrome

        -- Try all 16 combinations with a loop
        for i in 0 to 15 loop
            x_tb <= std_logic_vector(to_unsigned(i, 4));
            wait for 10 ns;
        end loop;

        wait; -- stop simulation
    end process;
end sim;
