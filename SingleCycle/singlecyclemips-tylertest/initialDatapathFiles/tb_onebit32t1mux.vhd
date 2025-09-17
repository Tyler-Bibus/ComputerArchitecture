-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering - EE Student
-- Iowa State University
-------------------------------------------------------------------------
-- tb_onebit32t1mux.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains the testbench for my implementation
-- of a 32-1 MUX using structural architecture
--
--
-- NOTES:
-- 2/13/25 by Travis Jakl
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- Usually name your testbench similar to below for clarity tb_<name>
-- TODO: change all instances of tb_TPU_MV_Element to reflect the new testbench.
entity tb_onebit32t1mux is
  generic(gCLK_HPER   : time := 10 ns;
          DATA_WIDTH  : integer := 8);   -- Generic for half of the clock cycle period, 
end tb_onebit32t1mux;				 -- unnecessary but I will leave it for reference sake

architecture mixed of tb_onebit32t1mux is

-- Define the total clock period time
constant cCLK_PER  : time := gCLK_HPER * 2;  -- Also unnecessary but I will leave it for reference sake

-- We will be instantiating our design under test (DUT), so we need to specify its
-- component interface.
-- TODO: change component declaration as needed.
component onebit32t1mux is
    port(i_S        : in std_logic_vector(4 downto 0);
         i_data_in  : in std_logic_vector(31 downto 0);
         o_data_out : out std_logic);  
  end component;

-- Create signals for all of the inputs and outputs of the file that you are testing
-- := '0' or := (others => '0') just make all the signals start at an initial value of zero

signal CLK, reset : std_logic := '0'; -- unnecassary but I will leave it for reference sake

-- Input and Output signal are created for the 2-1 MUX tb.


signal s_Data         : std_logic_vector(31 downto 0) := x"12345678";
signal s_S          : std_logic_vector(4 downto 0);
signal s_F          : std_logic;

begin

  -- TODO: Actually instantiate the component to test and wire all signals to the corresponding
  -- input or output. Note that DUT0 is just the name of the instance that can be seen 
  -- during simulation. What follows DUT0 is the entity name that will be used to find
  -- the appropriate library component during simulation loading.
  DUT0: onebit32t1mux
  port map(          
            i_S        => s_S,
            i_data_in  => s_Data,
            o_data_out => s_F); 
  --You can also do the above port map in one line using the below format: http://www.ics.uci.edu/~jmoorkan/vhdlref/compinst.html

  
  --This first process is to setup the clock for the test bench
  P_CLK: process
  begin
    CLK <= '1';         -- clock starts at 1
    wait for gCLK_HPER; -- after half a cycle
    CLK <= '0';         -- clock becomes a 0 (negative edge)
    wait for gCLK_HPER; -- after half a cycle, process begins evaluation again
  end process;

  -- This process resets the sequential components of the design.
  -- It is held to be 1 across both the negative and positive edges of the clock
  -- so it works regardless of whether the design uses synchronous (pos or neg edge)
  -- or asynchronous resets.
  P_RST: process
  begin
  	reset <= '0';   
    wait for gCLK_HPER/2;
	reset <= '1';
    wait for gCLK_HPER*2;
	reset <= '0';
	wait;
  end process;  
  
  -- Assign inputs for each test case.
  -- TODO: add test cases as needed.
  P_TEST_CASES: process
  begin
    wait for gCLK_HPER/2; -- for waveform clarity, I prefer not to change inputs on clk edges

    -- Run through all iterations
    s_S  <= b"00000";
    wait for cCLK_PER;
    s_S  <= b"00001";
    wait for cCLK_PER;
    s_S  <= b"00010";
    wait for cCLK_PER;
    s_S  <= b"00011";
    wait for cCLK_PER;
    s_S  <= b"00100";
    wait for cCLK_PER;
    s_S  <= b"00101";
    wait for cCLK_PER;
    s_S  <= b"00110";
    wait for cCLK_PER;
    s_S  <= b"00111";
    wait for cCLK_PER;
    s_S  <= b"01000";
    wait for cCLK_PER;
    s_S  <= b"01001";
    wait for cCLK_PER;
    s_S  <= b"01010";
    wait for cCLK_PER;
    s_S  <= b"01011";
    wait for cCLK_PER;
    s_S  <= b"01100";
    wait for cCLK_PER;
    s_S  <= b"01101";
    wait for cCLK_PER;
    s_S  <= b"01110";
    wait for cCLK_PER;
    s_S  <= b"01111";
    wait for cCLK_PER;
    s_S  <= b"10000";
    wait for cCLK_PER;
    s_S  <= b"10001";
    wait for cCLK_PER;
    s_S  <= b"10010";
    wait for cCLK_PER;
    s_S  <= b"10011";
    wait for cCLK_PER;
    s_S  <= b"10100";
    wait for cCLK_PER;
    s_S  <= b"10101";
    wait for cCLK_PER;
    s_S  <= b"10110";
    wait for cCLK_PER;
    s_S  <= b"10111";
    wait for cCLK_PER;
    s_S  <= b"11000";
    wait for cCLK_PER;
    s_S  <= b"11001";
    wait for cCLK_PER;
    s_S  <= b"11010";
    wait for cCLK_PER;
    s_S  <= b"11011";
    wait for cCLK_PER;
    s_S  <= b"11100";
    wait for cCLK_PER;
    s_S  <= b"11101";
    wait for cCLK_PER;
    s_S  <= b"11110";
    wait for cCLK_PER;
    s_S  <= b"11111";
    wait for cCLK_PER;

    wait;
  end process;

end mixed;
