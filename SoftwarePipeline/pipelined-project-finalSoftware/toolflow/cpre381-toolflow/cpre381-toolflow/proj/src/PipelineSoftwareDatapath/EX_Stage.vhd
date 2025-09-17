-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- EX_Stage.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an EX Stage module for our top level processor
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity EX_Stage is
  port(i_CLK        : in  std_logic;                            -- Clock input
       i_RST        : in  std_logic;                            -- Reset input                        

       -- Instruction and data inputs
       i_instruction_data : in  std_logic_vector(31 downto 0);  -- Full Instruction Input
       i_immediate_data   : in  std_logic_vector(31 downto 0);  -- Extended Immediate Input 
       i_rt_data          : in  std_logic_vector(31 downto 0);  -- Rt Data Input
       i_rs_data          : in  std_logic_vector(31 downto 0);  -- Rs Data Input

       -- Individual control signal outputs
       i_ALUOp         : in  std_logic_vector(5 downto 0);       
       i_BranchCtl     : in  std_logic;                                                  
       i_ALUSrc        : in  std_logic;                                                
       i_BranchNE      : in  std_logic;                             
       
       -- Data outputs
       o_ALUSrc_out       : out  std_logic_vector(31 downto 0);
       o_ALU              : out  std_logic_vector(31 downto 0); 
       o_Overflow         : out  std_logic;
       
       -- Individual control signal outputs
       o_Branch        : out  std_logic);
end EX_Stage;

architecture structure of EX_Stage is

    -- 2:1 32 bit mux
    component mux2t1_N is
        generic (N : integer := 32); 
        port (
            i_S : in std_logic;
            i_D0 : in std_logic_vector(N - 1 downto 0);
            i_D1 : in std_logic_vector(N - 1 downto 0);
            o_O : out std_logic_vector(N - 1 downto 0));
    end component;

    -- ALU Control Unit
    component alu_control_unit is
        port (
            i_funct : in std_logic_vector(5 downto 0); -- Funct from IMem
            i_ALUOp : in std_logic_vector(5 downto 0); -- From Main Control Logic: usage => just opcode if instr uses ALU
            o_Sel : out std_logic_vector(4 downto 0); -- Signal to select output (See Green Card for selection)
            o_ShiftDir : out std_logic; -- Signal for shift direction (0 == left, 1 == Right)
            o_OverflowEn : out std_logic; -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
            o_ShiftArith : out std_logic; -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
            o_AddSub : out std_logic); -- Signal for Add/Sub (0 == Add, 1 == Sub)
    end component;

    -- ALU Unit
    component alu is
        port (
            i_input1 : in std_logic_vector(31 downto 0); -- Input 1 32 bit input
            i_input2 : in std_logic_vector(31 downto 0); -- Input 2 32 bit input
            i_shiftAmt : in std_logic_vector(4 downto 0); -- Shift amount 5 bit input (SHAMT Bits)
            i_sel : in std_logic_vector(4 downto 0); -- Select 5 bit input (ALU Control Bits)
            i_addSub : in std_logic; -- Add/Subtract control bit
            i_shiftDir : in std_logic; -- Shift direction control bit
            i_shiftArith : in std_logic; -- Shift arithmetic control bit
            o_zero : out std_logic; -- Zero flag output
            o_overflow : out std_logic; 
            o_output : out std_logic_vector(31 downto 0)); -- Output 32 bit output
    end component;

    -- AND Gate
    component andg2
        port (
            i_A : in std_logic;
            i_B : in std_logic;
            o_F : out std_logic);
    end component;

    -- OR Gate
    component org2 is
        port(
            i_A  : in std_logic;
            i_B  : in std_logic;
            o_F  : out std_logic);
    end component;

    -- NOT Gate
    component invg
        port(
            i_A          : in std_logic;
            o_F          : out std_logic);
    end component;

    -- SIGNALS --
    signal s_ALU_zero               : std_logic;                     -- ALU Zero signal
    signal s_not_zero               : std_logic;                     -- Inverted ALU Zero signal
    signal s_data_sel_MUX_out       : std_logic_vector(31 downto 0); -- Data Selection MUX Output
    signal s_BranchNE_AND_not_zero  : std_logic;                     -- BranchNE & ~zero              <--
    signal s_BranchCTL_AND_zero     : std_logic;                     -- BranchCTL & zero              <--
    signal s_Branch_OR_output       : std_logic;                     -- OR Output of two signals above ^^
    signal s_ALU_overflow_out       : std_logic;                     -- ALU Overflow output signal

    -- ALU Control Output Signals
    signal s_ALU_Control_out_Sel        : std_logic_vector(4 downto 0); -- Signal to select output (See Green Card for selection)
    signal s_ALU_Control_out_ShiftDir   : std_logic;                    -- Signal for shift direction (0 == left, 1 == Right)
    signal s_ALU_Control_out_OverflowEn : std_logic;                    -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
    signal s_ALU_Control_out_ShiftArith : std_logic;                    -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
    signal s_ALU_Control_out_AddSub     : std_logic;                    -- Signal for Add/Sub (0 == Add, 1 == Sub)

begin

    -- ALU Control
    aluControl : alu_control_unit
    port map (
        i_funct      => i_instruction_data(5 downto 0), -- Funct from instruction data
        i_ALUOp      => i_ALUOp,                        -- ALUOp from ID/EX Reg
        o_Sel        => s_ALU_Control_out_Sel,            -- Signal to select output (See Green Card for selection)
        o_ShiftDir   => s_ALU_Control_out_ShiftDir,       -- Signal for shift direction (0 == left, 1 == Right)
        o_OverflowEn => s_ALU_Control_out_OverflowEn,     -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
        o_ShiftArith => s_ALU_Control_out_ShiftArith,     -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
        o_AddSub     => s_ALU_Control_out_AddSub         -- Signal for Add/Sub (0 == Add, 1 == Sub)
    );

    -- 2:1 32bit mux into ALU
    aluInput2 : mux2t1_N
    port map (
        i_S  => i_ALUSrc,
        i_D0 => i_rt_data,
        i_D1 => i_immediate_data, 
        o_O  => s_data_sel_MUX_out
    );

    o_ALUSrc_out <= i_rt_data; -- Output ALUSrc from Select MUX

    -- ALU 
    aluUnit : alu
    port map (
        i_input1     => i_rs_data,                          -- Input 1 32 bit input
        i_input2     => s_data_sel_MUX_out,                 -- Input 2 32 bit input
        i_shiftAmt   => i_instruction_data(10 downto 6),    -- Shift amount 5 bit input (SHAMT Bits)
        i_sel        => s_ALU_Control_out_Sel,                -- Select 5 bit input (ALU Control Bits)
        i_addSub     => s_ALU_Control_out_AddSub,             -- Add/Subtract control bit
        i_shiftDir   => s_ALU_Control_out_ShiftDir,           -- Shift direction control bit
        i_shiftArith => s_ALU_Control_out_ShiftArith,         -- Shift arithmetic control bit
        o_zero       => s_ALU_zero,                         -- Zero flag output
        o_overflow   => s_ALU_overflow_out,                 -- Overflow output
        o_output     => o_ALU                               -- Output 32 bit output
    );

    -- Overflow Output AND Gate
    OvOut : andg2 
    port map(
            i_A => s_ALU_overflow_out,
            i_B => s_ALU_Control_out_OverflowEn,
            o_F => o_Overflow
    );

    -------------------------
    -- Branch Signal Logic --
    -------------------------

    ANDGate1 : andg2 
    port map(
            i_A => s_ALU_zero,
            i_B => i_BranchCtl,
            o_F => s_BranchCTL_AND_zero
    );

    NOTGate : invg 
    port map(
            i_A => s_ALU_zero,
            o_F => s_not_zero
    );

    ANDGate2 : andg2 
    port map(
            i_A => s_not_zero,
            i_B => i_BranchNE,
            o_F => s_BranchNE_AND_not_zero
    );

    ORGate : org2 
    port map(
            i_A => s_BranchCTL_AND_zero,
            i_B => s_BranchNE_AND_not_zero,
            o_F => o_Branch
    );

        

end structure;