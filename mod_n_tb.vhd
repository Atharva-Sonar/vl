LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
 
ENTITY mod_n_tb IS
END mod_n_tb;
 
ARCHITECTURE behavior OF mod_n_tb IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT mod_n
    PORT(
         rst : IN  std_logic;
         pr : IN  std_logic;
         clk : IN  std_logic;
         dir : IN  std_logic;
         Q : OUT  std_logic_vector(4 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal rst : std_logic := '0';
   signal pr : std_logic := '0';
   signal clk : std_logic := '0';
   signal dir : std_logic := '0';

 	--Outputs
   signal Q : std_logic_vector(4 downto 0);

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: mod_n PORT MAP (
          rst => rst,
          pr => pr,
          clk => clk,
          dir => dir,
          Q => Q
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc_dir: process
   begin		
      dir<= not(dir);
		wait for 320 ns;
   end process;

	stim_proc_rst: process
   begin		
      wait for 680 ns;
		rst <= '1';
		wait for 40 ns;
		rst<='0';
		wait;
		
   end process;
	
	stim_proc_pr: process
   begin		
      pr<='1';
		wait for 40 ns;
		pr<='0';
		wait;
		
   end process;
END;
