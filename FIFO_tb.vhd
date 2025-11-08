LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;

 
ENTITY FIFO_tb IS
END FIFO_tb;
 
ARCHITECTURE behavior OF FIFO_tb IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT FIFO
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         rd_en : IN  std_logic;
         wr_en : IN  std_logic;
         data_in : IN  std_logic_vector(7 downto 0);
         data_out : OUT  std_logic_vector(7 downto 0);
         fifo_empty : OUT  std_logic;
         fifo_full : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '0';
   signal rd_en : std_logic := '0';
   signal wr_en : std_logic := '0';
   signal data_in : std_logic_vector(7 downto 0) := (others => '0');

 	--Outputs
   signal data_out : std_logic_vector(7 downto 0) := (OTHERS => '0');
   signal fifo_empty : std_logic := '0';
   signal fifo_full : std_logic := '0';
	signal i : integer :=16;

   -- Clock period definitions
   constant clk_period : time := 10 ns;
	constant depth : integer :=16;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: entity work.FIFO generic map(depth => depth) PORT MAP (
          clk => clk,
          rst => rst,
          rd_en => rd_en,
          wr_en => wr_en,
          data_in => data_in,
          data_out => data_out,
          fifo_empty => fifo_empty,
          fifo_full => fifo_full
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
   stim_proc: process
   begin		
      rst <= '1';
		wait for clk_period;
		rst <='0';
		wait for clk_period*3;
		wr_en <= '1';
		rd_en <='0';
		for i in 1 to 16 loop
			Data_In <= conv_std_logic_vector(i,8);
			wait for clk_period;
		end loop;
		wr_en<='0';
		rd_en<='0';
		wait for clk_period*5;
		
		wr_en<='0';
		rd_en<='1';
		wait for clk_period*16;
		wr_en<='0';
		rd_en<='0';
		wait for clk_period;
		rst <='1';
		wait for clk_period;
		rst<='0';
		

		
      wait;
   end process;

END;
