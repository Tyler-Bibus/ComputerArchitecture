-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- IF_ID.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an IF/ID register
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity IF_ID is
  port(i_CLK        : in  std_logic;                         -- Clock input
       i_RST        : in  std_logic;                         -- Reset input
       i_WE         : in  std_logic;                         -- Write enable input
       i_pc_plus4   : in  std_logic_vector(31 downto 0);     -- PC+4 input
       i_idata      : in  std_logic_vector(31 downto 0);     -- Instruction Memory data input 
       o_idata      : out std_logic_vector(31 downto 0);      -- Full Instruction output
       o_pc_plus4   : out std_logic_vector(31 downto 0));     -- PC+4 output   
end IF_ID;

architecture mixed of IF_ID is

  --Registers
  component reg_N is
  generic(N : integer := 32);
    port(i_CLK        : in std_logic;                          -- Clock input
        i_RST        : in std_logic;                          -- Reset input
        i_WEn        : in std_logic;                          -- Write enable input
        i_D          : in std_logic_vector(N-1 downto 0);     -- Data value input
        o_Q          : out std_logic_vector(N-1 downto 0));   -- Data value output
  end component;


begin

  instruction_reg : reg_N
  port map(
          i_CLK => i_CLK,       --clock
          i_RST => i_RST,       --Reset
          i_WEn => i_WE,        --write enable
          i_D => i_idata,       --data input from I Mem 
          o_Q => o_idata);      --output from reg

  pc_plus4_reg : reg_N
  port map(
          i_CLK => i_CLK,       --clock
          i_RST => i_RST,       --Reset
          i_WEn => i_WE,        --write enable
          i_D => i_pc_plus4,    --pc+4 input
          o_Q => o_pc_plus4);   --pc+4 output



  
end mixed;