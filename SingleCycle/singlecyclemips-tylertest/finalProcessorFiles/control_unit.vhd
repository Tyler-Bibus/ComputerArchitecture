-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- control_unit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is a control unit module for our CPU
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_package.all;

entity control_unit is
  port(i_inst              : in std_logic_vector(5 downto 0);     -- Instruction from Instruction Mem
       o_ALUOp             : out std_logic_vector(5 downto 0); -- ALU Operation TO BE DETERMINED DEPENDING ON HOW THE ALU CONTROL IS COMPRISED
       o_RegDst            : out std_logic;                       -- Signal for rd write
       o_Branch            : out std_logic;                       -- Signal for Branch
       o_MemRead           : out std_logic;                       -- Signal to read from Memory
       o_MemToReg          : out std_logic;                       -- Signal to send Memory data to reg file
       o_MemWrite          : out std_logic;                       -- Signal to write to Memory
       o_ALUSrc            : out std_logic;                       -- Signal for ALUSrc (0-Reg vs 1-Immediate)
       o_RegWrite          : out std_logic);                      -- Signal to write to reg

end control_unit;

---- DISCUSSION TOPICS FOR NEXT MEETING:
--
------- ALU CONTROL, INPUTS AND OUTPUTS, WHOS CREATING IT 
--
------- WHAT TO DO ABOUT OUR LOADING FUNCTIONS, PROVIDED AND CREATED
--
------- TAKE ANOTHER LOOK AT TOP LEVEL DIAGRAM, MAKE ADJUSTMENTS AS NEEDED
--
------- IS BARREL SHIFTER ENCORPORATED IN CONTROL UNIT??

-------------------------------- TO DO ---------------------------------
--                                                                    --
-- - Implement different branch signals to specify function length    --
--                                                                    --
-- - When ALU control setup, add ALUOp output signal                  --
--                                                                    --
------------------------------------------------------------------------


-- inst = 000000  // R Type Instruction
-- RegDst = 1, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 0, RegWrite = 1

-- inst = 001000  // I Type Instruction - addi
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 1, RegWrite = 1

-- inst = 001001  // I Type Instruction - addiu 
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 1, RegWrite = 1

-- inst = 001100  // I Type Instruction - andi
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 1, RegWrite = 1

-- inst = 000100  // I Type Instruction - beq
-- RegDst = 0, Branch = 1, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = X, RegWrite = 0

-- inst = 000101  // I Type Instruction - bne
-- RegDst = 0, Branch = 1, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = X, RegWrite = 0

-- inst = 100100  // I Type Instruction - lbu
-- RegDst = 0, Branch = 0, MemRead = 1, MemToReg = 1, MemWrite = 0, ALUSrc = 1, RegWrite = 1  
-- *************** Might have to make some adjustments for specific load instruction

-- inst = 100101  // I Type Instruction - lhu
-- RegDst = 0, Branch = 0, MemRead = 1, MemToReg = 1, MemWrite = 0, ALUSrc = 1, RegWrite = 1  
-- *************** Might have to make some adjustments for specific load instruction

-- inst = ??????  // I Type Instruction - lb  *************** SELF CREATED
-- RegDst = 0, Branch = 0, MemRead = 1, MemToReg = 1, MemWrite = 0, ALUSrc = 1, RegWrite = 1  
-- *************** Might have to make some adjustments for specific load instruction

-- inst = ??????  // I Type Instruction - lh  *************** SELF CREATED
-- RegDst = 0, Branch = 0, MemRead = 1, MemToReg = 1, MemWrite = 0, ALUSrc = 1, RegWrite = 1  
-- *****************Might have to make some adjustments for specific load instruction

-- inst = 001111  // I Type Instruction - lui
-- RegDst = 0, Branch = 0, MemRead = 1, MemToReg = 1, MemWrite = 0, ALUSrc = 1, RegWrite = 1  
-- *****************Might have to make some adjustments for specific load instruction

-- inst = 100011  // I Type Instruction - lw
-- RegDst = 0, Branch = 0, MemRead = 1, MemToReg = 1, MemWrite = 0, ALUSrc = 1, RegWrite = 1  
-- *****************Might have to make some adjustments for specific load instruction

-- inst = 001101  // I Type Instruction - ori
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 1, RegWrite = 1

-- inst = 001010  // I Type Instruction - slt
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 1, RegWrite = 1

-- inst = 001010  // I Type Instruction - slti
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = 1, RegWrite = 1

-- inst = 101011  // I Type Instruction - sw
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 1, ALUSrc = 1, RegWrite = 1  

-- inst = 100000  // J Type Instruction - j
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = X, RegWrite = 0  

-- inst = 110000  // J Type Instruction - jal
-- RegDst = 0, Branch = 0, MemRead = 0, MemToReg = 0, MemWrite = 0, ALUSrc = X, RegWrite = 1  


architecture dataflow of control_unit is

begin

  o_ALUOp     <=  i_inst;
  o_RegDst    <= '1' when i_inst = "000000" else '0';
  o_Branch    <= '1' when (i_inst = "000100" or i_inst = "000101") else '0';
  o_MemRead   <= '1' when (i_inst = "100100" or i_inst = "100101" or i_inst = "001111" 
                  or i_inst = "100011") else '0';
  o_MemToReg  <= '1' when (i_inst = "100100" or i_inst = "100101" or i_inst = "001111" 
                  or i_inst = "100011") else '0';
  o_MemWrite  <= '1' when i_inst = "101011" else '0';
  o_ALUSrc    <= '1' when (i_inst = "001000" or i_inst = "001001" or i_inst = "001100" 
                  or i_inst = "001101" or i_inst = "001010" or i_inst = "100100" 
                  or i_inst = "100101" or i_inst = "001111" or i_inst = "100011" 
                  or i_inst = "101011") else '0';
  o_RegWrite  <= '1' when (i_inst = "000000" or i_inst = "001000" or i_inst = "001001" 
                  or i_inst = "001100" or i_inst = "001101" or i_inst = "001010" 
                  or i_inst = "100100" or i_inst = "100101" or i_inst = "001111" 
                  or i_inst = "100011" or i_inst = "110000") else '0';
  
end dataflow;