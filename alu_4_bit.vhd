
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
entity alu_4_bit is
    Port ( A : in  STD_LOGIC_VECTOR (3 downto 0);
           B : in  STD_LOGIC_VECTOR (3 downto 0);
           F : in  STD_LOGIC_VECTOR (2 downto 0);
           Y : out  STD_LOGIC_VECTOR (3 downto 0);
           CARRY_SIGN : out  STD_LOGIC);
end alu_4_bit;

architecture alu_4_bit_arch of alu_4_bit is
signal result: STD_LOGIC_VECTOR(4 DOWNTO 0):= (OTHERS => '0');
begin
    PROCESS(A,B,F)
	 BEGIN
	     CASE F IS 
		  -- 6 LOGICAL OPERATIONS FROM F="000" TO F="101"
		      WHEN "000" => 
                result <= '0' & (A AND B);
				WHEN "001" => 
                result <= '0' & (A NAND B);
				WHEN "010" => 
                result <= '0' & (A OR B);
				WHEN "011" => 
                result <= '0' & (A NOR B);
				WHEN "100" => 
                result <= '0' & (A XOR B);
				WHEN "101" => 
                result <= '0' & (A XNOR B);
					 
			-- ADDITION OPERATION  , F="110"
			   WHEN "110" => 
                result <= ('0' & A) + ('0' & B);
				WHEN OTHERS =>
				    IF A < B THEN
					     --result <= '0' & (NOT B);
						  --result <= result+1;
						  --result<= ('0' & A ) + result;
						  --result<= (NOT result) + 1 ;
						  result <= (NOT(('0' &A) +('0' &(NOT B))+1))+1 ;
					 ELSE 
					     result <= ('0' & A) - ('0' & B);
					 END IF;
			END CASE;
	  END PROCESS;
	  Y<= result(3 DOWNTO 0);
	  CARRY_SIGN <=result(4);
					 
				
end alu_4_bit_arch;

