---------------------------------------------------------------------------
----- 3 bit Down Counter
----- Arunkarthyk
---------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

----------------------------- Entity declaration --------------------------
entity downcounter is              
	Port ( clk : in STD_LOGIC;
		   count : out STD_LOGIC_VECTOR(2 downto 0));
end downcounter;
------------------------- End of Entity declaration -----------------------

----------------------------- Architecture block --------------------------
ARCHITECTURE Behavioral of downcounter is  

SIGNAL count_internal : unsigned(2 downto 0) := "000";
SIGNAL count_internal_new : unsigned(2 downto 0);

BEGIN


	
------------------------------- State memory ------------------------------
statemem : PROCESS (clk)
BEGIN
	IF rising_edge(clk) THEN
		count_internal <= count_internal_new;
	END IF;
END PROCESS statemem;
------------------------- End of State memory -----------------------------

------------------------- Next state logic --------------------------------

nextstate : PROCESS (count_internal)

BEGIN
	IF count_internal = "000" THEN
		count_internal_new <= "111";
	ELSE
		count_internal_new <= count_internal-1;
	END IF;
END PROCESS nextstate;
---------------------------------------------------------------------------

------------------------------- Output logic ------------------------------
	count <= STD_LOGIC_VECTOR(count_internal);
---------------------------------------------------------------------------

 	
	
END Behavioral;

------------------------- End of Architecture block -----------------------