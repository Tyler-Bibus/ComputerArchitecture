-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering - EE Student
-- Iowa State University
-------------------------------------------------------------------------


-- tb_decoder5t32.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench of an edge-triggered
-- register of N bit width using structural VHDL.
--
--
-- NOTES:
-- 2/13/25 by Travis Jakl
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_control_unit is
  generic(gCLK_HPER   : time := 50 ns;
  	  DATA_WIDTH  : integer := 32);
end tb_control_unit;

architecture structural of tb_control_unit is
  
    -- Calculate the clock period as twice the half-period
    constant cCLK_PER  : time := gCLK_HPER * 2;

    component control_unit
      port(i_inst      : in std_logic_vector(5 downto 0);
           o_ALUOp     : out std_logic_vector(5 downto 0);
           o_RegDst    : out std_logic;
           o_Branch    : out std_logic;
           o_MemRead   : out std_logic;
           o_MemToReg  : out std_logic;
           o_MemWrite  : out std_logic;
           o_ALUSrc    : out std_logic;
           o_RegWrite  : out std_logic);
    end component;
  
    signal s_inst      : std_logic_vector(5 downto 0);
    signal s_ALUOp     : std_logic_vector(5 downto 0);
    signal s_RegDst    : std_logic;
    signal s_Branch    : std_logic;
    signal s_MemRead   : std_logic;
    signal s_MemToReg  : std_logic;
    signal s_MemWrite  : std_logic;
    signal s_ALUSrc    : std_logic;
    signal s_RegWrite  : std_logic;

begin

    DUT: control_unit
  port map(i_inst    => s_inst,
           o_ALUOp   => s_ALUOp,
           o_RegDst  => s_RegDst,
           o_Branch  => s_Branch,
           o_MemRead => s_MemRead,
           o_MemToReg => s_MemToReg,
           o_MemWrite => s_MemWrite,
           o_ALUSrc  => s_ALUSrc,
           o_RegWrite => s_RegWrite);

  -- Testbench process  
  P_TB: process
  begin
    -- Testing different instruction inputs
    s_inst <= "000000"; wait for cCLK_PER; -- R-Type
    s_inst <= "001000"; wait for cCLK_PER; -- addi
    s_inst <= "001001"; wait for cCLK_PER; -- addiu
    s_inst <= "001100"; wait for cCLK_PER; -- andi
    s_inst <= "000100"; wait for cCLK_PER; -- beq
    s_inst <= "000101"; wait for cCLK_PER; -- bne
    s_inst <= "100100"; wait for cCLK_PER; -- lbu
    s_inst <= "100101"; wait for cCLK_PER; -- lhu
    s_inst <= "001111"; wait for cCLK_PER; -- lui
    s_inst <= "100011"; wait for cCLK_PER; -- lw
    s_inst <= "001101"; wait for cCLK_PER; -- ori
    s_inst <= "001010"; wait for cCLK_PER; -- slti
    s_inst <= "101011"; wait for cCLK_PER; -- sw
    s_inst <= "100000"; wait for cCLK_PER; -- j
    s_inst <= "110000"; wait for cCLK_PER; -- j (variant)
    
    wait;
  end process;
  
end structural;
