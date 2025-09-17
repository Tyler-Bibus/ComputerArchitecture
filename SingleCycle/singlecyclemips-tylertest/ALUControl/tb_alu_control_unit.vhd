-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering - EE Student
-- Iowa State University
-------------------------------------------------------------------------


-- tb_alu_control_unit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench for the single cycle
-- MIPS alu control unit
--
--
-- NOTES:
-- 3/8/25 by Tyler Bibus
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

    component alu_control_unit
      port(i_funct            : in std_logic_vector(5 downto 0);     -- Funct from IMem
            i_ALUOp           : in std_logic_vector(5 downto 0);  -- From Main Control Logic: usage => just opcode if instr uses ALU
            o_Sel             : out std_logic_vector(4 downto 0);    -- Signal to select output (See Green Card for selection)
            o_ShiftDir        : out std_logic;                       -- Signal for shift direction (0 == left, 1 == Right)
            o_OverflowEn      : out std_logic;                       -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
            o_ShiftArith      : out std_logic;                       -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
            o_AddSub          : out std_logic);                      -- Signal for Add/Sub (0 == Add, 1 == Sub)
    end component;
  
    signal s_funct           : std_logic_vector(5 downto 0);     -- Funct from IMem
    signal s_ALUOp           : std_logic_vector(5 downto 0);  -- From Main Control Logic: usage => just opcode if instr uses ALU
    signal s_Sel             : std_logic_vector(4 downto 0);    -- Signal to select output (See Green Card for selection)
    signal s_ShiftDir        : std_logic;                       -- Signal for shift direction (0 == left, 1 == Right)
    signal s_OverflowEn      : std_logic;                       -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
    signal s_ShiftArith      : std_logic;                       -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
    signal s_AddSub          : std_logic;

begin

    DUT: alu_control_unit
  port map(i_funct    => s_funct,
           i_ALUOp  => s_ALUOp,
           o_Sel  => s_Sel,
           o_ShiftDir => s_ShiftDir,
           o_ShiftArith => s_ShiftArith,
           o_AddSub => s_AddSub,
           o_OverflowEn => s_OverflowEn);

  -- Testbench process  
  P_TB: process
  begin

    ---------- TEST R TYPE (OPCODE = 000000) ------------
    s_ALUOp <= "000000"; wait for cCLK_PER; -- Set Opcode to 000000
    s_funct <= "000000"; wait for cCLK_PER; -- Test SLL
    s_funct <= "100000"; wait for cCLK_PER; -- Test ADD
    s_funct <= "100001"; wait for cCLK_PER; -- Test ADDU
    s_funct <= "100100"; wait for cCLK_PER; -- Test AND
    s_funct <= "100111"; wait for cCLK_PER; -- Test NOR
    s_funct <= "100101"; wait for cCLK_PER; -- Test OR
    s_funct <= "101010"; wait for cCLK_PER; -- Test SLT
    s_funct <= "000010"; wait for cCLK_PER; -- Test SRL
    s_funct <= "100010"; wait for cCLK_PER; -- Test SUB
    s_funct <= "100011"; wait for cCLK_PER; -- Test SUBU
    -- TODO remaining tests on undecided codes --

    ---------- WAIT FOR CLEAR CHANGE TO I TYPE ---------
    wait for cCLK_PER;
    wait for cCLK_PER;

    ---------- TEST I TYPE (FUNCT = 000000) ------------
    s_funct <= "111111"; wait for cCLK_PER; -- Set funct to 111111 (can be any value)
    s_ALUOp <= "001000"; wait for cCLK_PER; -- Test ADDI
    s_ALUOp <= "001001"; wait for cCLK_PER; -- Test ADDIU
    s_ALUOp <= "001100"; wait for cCLK_PER; -- Test ANDI
    s_ALUOp <= "000100"; wait for cCLK_PER; -- Test BEQ
    s_ALUOp <= "000101"; wait for cCLK_PER; -- Test BNE
    s_ALUOp <= "100100"; wait for cCLK_PER; -- Test LBU
    s_ALUOp <= "100101"; wait for cCLK_PER; -- Test LHU
    s_ALUOp <= "001111"; wait for cCLK_PER; -- Test LUI
    s_ALUOp <= "100011"; wait for cCLK_PER; -- Test LW
    s_ALUOp <= "001101"; wait for cCLK_PER; -- Test ORI
    s_ALUOp <= "001010"; wait for cCLK_PER; -- Test SLTI
    s_ALUOp <= "101011"; wait for cCLK_PER; -- Test SW
    -- TODO remaining cases on undecided codes --
    
    wait;
  end process;
  
end structural;
