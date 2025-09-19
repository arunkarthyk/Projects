-------------------------------------------------------------
----- Moving Light
----- Arunkarthyk
-------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity movinglight is
	Port ( clk : in STD_LOGIC;
		   btnl : in STD_LOGIC;    --Rotate LEDs left
		   btnr : in STD_LOGIC;    --Rotate LEDs right
		   btnc : in STD_LOGIC;    --Stop rotation of LEDs 
		   btnd : in STD_LOGIC;    --Copy pattern of Switch to LEDs
		   switch : in STD_LOGIC_VECTOR (7 downto 0); 
		   led : out STD_LOGIC_VECTOR (7 downto 0)); 
end movinglight;


architecture Behavioral of movinglight is

SIGNAL led_reg : STD_LOGIC_VECTOR (7 downto 0) := x"03";
SIGNAL move_left : std_logic := '0';
SIGNAL move_right : std_logic := '0';
SIGNAL pulse : std_logic := '0';



CONSTANT MAXCOUNT : INTEGER := 3;
SUBTYPE Count_type IS INTEGER RANGE 0 to MAXCOUNT;
BEGIN
	led <= led_reg;
pulse_gen : PROCESS(clk)
VARIABLE cnt : Count_type := MAXCOUNT;
BEGIN
	IF rising_edge(clk) THEN
		pulse <= '0';
			IF cnt = 0 THEN
				pulse <= '1';
				cnt := MAXCOUNT;
			ELSE
				cnt := cnt -1;
			END IF;
	END IF;
END PROCESS pulse_gen;

mvlogic : PROCESS (clk,btnl,btnr,btnc)
BEGIN
	IF rising_edge(clk) THEN
		IF btnl = '1' THEN
			move_left <= '1';
			move_right <= '0';
		ELSIF btnc='1' THEN
			move_left <= '0';
			move_right <= '0';
		ELSIF btnr='1' THEN
			move_left <= '0';
			move_right <= '1';
		END IF;
	END IF;
END PROCESS mvlogic;

lr_rot : PROCESS (clk,btnl,btnr,btnc,pulse)
BEGIN
	IF rising_edge(clk) THEN
		IF btnd = '1' THEN
			led_reg <= switch;
		ELSIF pulse='1' THEN
			IF move_left='1' THEN 
				led_reg <= led_reg(6 downto 0) & led_reg(7);
			ELSIF move_right='1' THEN 
				led_reg <= led_reg(0) & led_reg(7 downto 1);
			END IF;
		END IF;
	END IF;
END PROCESS lr_rot;
end Behavioral;