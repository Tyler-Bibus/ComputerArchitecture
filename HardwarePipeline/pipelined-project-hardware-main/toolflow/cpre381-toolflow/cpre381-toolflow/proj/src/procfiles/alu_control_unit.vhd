-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- alu_control_unit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is a control unit module for our ALU
--
--
-------------------------------------------------------------------------
-- TODO: Add funtionality for unknown codes
--
--
-------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity alu_control_unit is
  port(i_funct              : in std_logic_vector(5 downto 0);     -- Funct from IMem
       i_ALUOp              : in std_logic_vector(5 downto 0);  -- From Main Control Logic: usage => just opcode if instr uses ALU
       o_Sel             : out std_logic_vector(4 downto 0);    -- Signal to select output (See Green Card for selection)
       o_ShiftDir        : out std_logic;                       -- Signal for shift direction (0 == left, 1 == Right)
       o_OverflowEn      : out std_logic;                       -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
       o_ShiftArith      : out std_logic;                       -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
       o_AddSub          : out std_logic);                      -- Signal for Add/Sub (0 == Add, 1 == Sub)

end alu_control_unit;

---- DISCUSSION TOPICS FOR NEXT MEETING:
--
------- ALU CONTROL, INPUTS AND OUTPUTS, WHOS CREATING IT 
--      I will create ALU and ALU control - Tyler
------- LOADING FUNCTIONALITY?
--      Will we need a fetch controller? or will we just read from IMem as needed? - Tyler
------- IS BARREL SHIFTER ENCORPORATED IN CONTROL UNIT??
--      Yes, and outside set to shift bits left 2 (branch) - Tyler
--
--
------- HOW WILL WE MANAGE LOAD BYTE VS LHU VS LW?
--

----------------- R TYPE INSTRUCTIONS ------------------

-- funct = 000000  // R Type Instruction (SLL)
-- Sel = 00001, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 100000  (ADD)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 1, o_ShiftArith = 0

-- funct = 100001  (ADDU)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 100100  (AND)
-- Sel = 00100, o_ShiftDir = 0, o_AddSub = 0  o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 100111  (NOR)
-- Sel = 00011, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 100101  (OR)
-- Sel = 00010, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 101010  (SLT)
-- Sel = 00110, o_ShiftDir = 0, o_AddSub = 1, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 000010  (SRL)
-- Sel = 00001, o_ShiftDir = 1, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = 100010  (SUB)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 1, o_OverflowEn = 1, o_ShiftArith = 0

-- funct = 100011  (SUBU)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 1, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = ??????  (SRA)
-- Sel = 00001, o_ShiftDir = 1, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 1

-- funct = ??????  (XOR)
-- Sel = 00101, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = ??????  (SLLV)
-- Sel = 01001, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = ??????  (SRLV)
-- Sel = 01001, o_ShiftDir = 1, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- funct = ??????  (SRAV)
-- Sel = 01001, o_ShiftDir = 1, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 1



----------------- I TYPE INSTRUCTIONS ------------------

-- opcode = 001000  (ADDI)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 1, o_ShiftArith = 0

-- opcode = 001001  (ADDIU)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 001100  (ANDI)
-- Sel = 00100, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 000100  (BEQ)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 1, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 000101  (BNE) (External MUX to decide this?)
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 1, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 100100  (LBU) Basically just addiu? TODO: CONFIRM
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 100101  (LHU) Basically just addiu? TODO: CONFIRM
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 001111  (LUI) Basically SLL by 16?
-- Sel = 10000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 100011  (LW) Basically just addiu? TODO: CONFIRM
-- Sel = 00000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 001101  (ORI)
-- Sel = 00010, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 001010  (SLTI)
-- Sel = 00110, o_ShiftDir = 0, o_AddSub = 1, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = 101011  (SW) Basically just addiu? TODO: CONFIRM
-- Sel = 000000, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0

-- opcode = ??????  (XORI)
-- Sel = 00101, o_ShiftDir = 0, o_AddSub = 0, o_OverflowEn = 0, o_ShiftArith = 0




architecture dataflow of alu_control_unit is

begin

  o_Sel    <= "00000" when ((i_ALUOp="000000" and
                      (i_funct = "100000" 
                      or i_funct = "100001"
                      --or i_funct = "000100"
                      or i_funct = "100010"
                      or i_funct = "100011")) or i_ALUOp = "001000" or i_ALUOp = "001001" or i_ALUOp = "000100" 
                      or i_ALUOp = "000101" or i_ALUOp = "100100" or i_ALUOp = "100101" or i_ALUOp = "100011" or i_ALUOp = "101011")
                      else
                      "00001" when (i_ALUOp = "000000" and (i_funct = "000000" or i_funct = "000010" or i_funct = "000011"))
                      else
                      "00010" when ((i_ALUOp = "000000" and i_funct = "100101") or i_ALUOp = "001101")
                      else
                      "00011" when (i_ALUOp = "000000" and i_funct = "100111")
                      else
                      "00100" when ((i_ALUOp = "000000" and i_funct = "100100") or i_ALUOp = "001100")
                      else
                      "00101" when ((i_ALUOp = "000000" and i_funct = "100110") or i_ALUOp = "001110")
                      else
                      "00110" when ((i_ALUOp = "000000" and i_funct = "101010") or i_ALUOp = "001010")
                      else
                      "01001" when (i_ALUOp = "000000" and (i_funct = "000100" or i_funct = "000110" or i_funct = "000111"))
                      else
                      "10001" when (i_ALUOp = "001111")
                      else "00000";
  o_AddSub    <= '1' when ((i_ALUOp = "000000" and (i_funct = "101010" or i_funct = "100010" or i_funct = "100011")) 
                          or i_ALUOp = "000100" or i_ALUOp = "000101" or i_ALUOp = "000101" or i_ALUOp = "001010")
                      else '0';
  o_ShiftDir  <= '1' when (i_ALUOp = "000000" and (i_funct = "000010" or i_funct = "000011" or i_funct = "000110" or i_funct ="000111")) else '0';
  o_ShiftArith <= '1' when (i_ALUOp = "000000" and (i_funct = "111111" or i_funct = "000011" or i_funct ="000111")) else '0'; --TODO--
  o_OverflowEn <= '1' when ((i_ALUOp = "000000" and (i_funct = "100000" or i_funct = "100010")) or i_ALUOp = "001000") else '0';
  
end dataflow;