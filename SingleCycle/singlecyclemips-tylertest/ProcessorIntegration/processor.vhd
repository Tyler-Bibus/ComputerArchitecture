-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- processor.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a single cycle processor
--
--
-- NOTES:
-------------------------------------------------------------------------

-- IMPORTS --
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_package.all;

-- Only has clock and reset, reads instructions from memory
entity processor is
    port (
        i_clk : in std_logic; -- Clock input
        i_reset : in std_logic -- Reset input
    );
end processor;
architecture mixed of processor is
    -- Define Mixed (all sub components) --
    component fetch is
        port (
            i_PC : in std_logic_vector(31 downto 0); -- The last PC address
            i_init_jump_address : in std_logic_vector(25 downto 0); -- The jump address (instruction [25 - 0])
            i_control_jump : in std_logic; -- Jump control from control unit
            i_control_branch : in std_logic; -- Branch control from control unit
            i_alu_zero : in std_logic; -- Zero flag from ALU
            i_32_immediate : in std_logic_vector(31 downto 0); -- Instruction [15-0] after sign extension to 32 bits
            o_next_PC : out std_logic_vector(31 downto 0) -- final fetch output (next PC address)
        );
    end component;

    component control_unit is
        port (
            i_inst : in std_logic_vector(5 downto 0); -- Instruction from Instruction Mem
            o_ALUOp : out std_logic_vector(5 downto 0); -- ALU Operation TO BE DETERMINED DEPENDING ON HOW THE ALU CONTROL IS COMPRISED
            o_RegDst : out std_logic; -- Signal for rd write
            o_Branch : out std_logic; -- Signal for Branch
            o_MemRead : out std_logic; -- Signal to read from Memory
            o_MemToReg : out std_logic; -- Signal to send Memory data to reg file
            o_MemWrite : out std_logic; -- Signal to write to Memory
            o_ALUSrc : out std_logic; -- Signal for ALUSrc (0-Reg vs 1-Immediate)
            o_RegWrite : out std_logic -- Signal to write to reg
        );
    end component;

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
            o_output : out std_logic_vector(31 downto 0) -- Output 32 bit output
        );
    end component;

    -- 2:1 32 bit mux
    component mux2t1_N is
        generic (N : integer := 32); -- Generic of type integer for input/output data width. Default value is 32.
        port (
            i_S : in std_logic;
            i_D0 : in std_logic_vector(N - 1 downto 0);
            i_D1 : in std_logic_vector(N - 1 downto 0);
            o_O : out std_logic_vector(N - 1 downto 0));
    end component;

    -- 2:1 5 bit mux
    component mux2t1_5 is
        generic (N : integer := 5);
        port (
            i_S : in std_logic;
            i_D0 : in std_logic_vector(N - 1 downto 0);
            i_D1 : in std_logic_vector(N - 1 downto 0);
            o_O : out std_logic_vector(N - 1 downto 0));
    end component;

    -- 32 bit register (PC)
    component reg_N is
        generic (N : integer := 32);
        port (
            i_CLK : in std_logic; -- Clock input
            i_RST : in std_logic; -- Reset input
            i_WEn : in std_logic; -- Write enable input
            i_D : in std_logic_vector(N - 1 downto 0); -- Data value input
            o_Q : out std_logic_vector(N - 1 downto 0)); -- Data value output
    end component;

    -- register file
    component reg_file is
        generic (N : integer := 32);
        port (
            i_CLK : in std_logic; -- Clock input
            i_RST : in std_logic; -- Reset input
            i_WE : in std_logic; -- Write enable input
            i_Rd : in std_logic_vector(N - 1 downto 0); -- Data value input
            s_Rs, s_Rd, s_Rt : in std_logic_vector(4 downto 0); --register selectors
            o_Rs, o_Rt : out std_logic_vector(N - 1 downto 0)); -- Data value output
    end component;

    -- sign extender 16 to 32 bit
    component extender is
        generic (
            input : integer := 16;
            output : integer := 32
        );
        port (
            sign_extend : in std_logic; -- control switch
            ext_input : in std_logic_vector(input - 1 downto 0);
            ext_output : out std_logic_vector(output - 1 downto 0));
    end component;

    component mem is

        generic (
            DATA_WIDTH : natural := 32;
            ADDR_WIDTH : natural := 10
        );
        port (
            clk : in std_logic;
            addr : in std_logic_vector((ADDR_WIDTH - 1) downto 0);
            data : in std_logic_vector((DATA_WIDTH - 1) downto 0);
            we : in std_logic;
            q : out std_logic_vector((DATA_WIDTH - 1) downto 0)
        );
    end component;

    -- DEFINE ALL INTERNAL SIGNALS --
    -- PC Signals --
    signal internal_PC : std_logic_vector(31 downto 0); -- Program Counter
    signal internal_next_PC : std_logic_vector(31 downto 0); -- Next Program Counter

    -- Instruction --
    signal internal_inst : std_logic_vector(31 downto 0); -- Instruction

    -- Control Signals --
    signal internal_jump_ctrl : std_logic; -- Jump Control
    signal internal_branch_ctrl : std_logic; -- Branch Control
    signal internal_mem_read : std_logic; -- Memory Read
    signal internal_mem_to_reg : std_logic; -- Memory to Register
    signal internal_mem_write : std_logic; -- Memory Write
    signal internal_alu_src : std_logic; -- ALU Source
    signal internal_reg_write : std_logic; -- Register Write
    signal internal_alu_op : std_logic_vector(5 downto 0); -- ALU Operation

    -- ALU Control signals --

    signal internal_alu_sel : std_logic_vector(4 downto 0);
    signal internal_alu_addsub : std_logic;
    signal internal_alu_shiftDir : std_logic;
    signal internal_alu_shiftArith : std_logic;
    signal internal_alu_overflowEn : std_logic;


    -- ALU Signals --
    signal internal_zero_flag : std_logic; -- Zero Flag
    signal internal_alu_output : std_logic_vector(31 downto 0); -- ALU Output
    signal internal_alu_input2 : std_logic_vector(31 downto 0); -- ALU Input 2 from mux

    -- Register signals --
    signal internal_rs_value : std_logic_vector(31 downto 0); -- Register Source Value
    signal internal_rt_value : std_logic_vector(31 downto 0); -- Register Target Value
    signal internal_rd_value : std_logic_vector(31 downto 0); -- Register Destination Value
    signal internal_rs : std_logic_vector(4 downto 0); -- Register Source
    signal internal_rt : std_logic_vector(4 downto 0); -- Register Target
    signal internal_rd : std_logic_vector(4 downto 0); -- Register Destination

    signal internal_reg_dest : std_logic;

    -- Other dataflow signals --
    signal internal_sign_extended_imm : std_logic_vector(31 downto 0); -- Sign Extended Immediate

    signal internal_dmem_read : std_logic_vector(31 downto 0); -- Data Memory Read

    
    -- INSTANTIATE AND CONNECT --
begin

    -- PC Register
    pcReg: reg_N
    port map (
        i_CLK => i_clk, -- Clock input
        i_RST => i_reset, -- Reset input
        i_WEn => '1', -- Write enable input
        i_D => internal_next_PC, -- Data value input
        o_Q => internal_PC -- Data value output
    );

    -- Fetch Unit
    fetchUnit : fetch
    port map (
        i_PC => internal_PC, -- The last PC address
        i_init_jump_address => internal_inst(25 downto 0), -- The jump address (instruction [25 - 0])
        i_control_jump => internal_jump_ctrl, -- Jump control from control unit
        i_control_branch => internal_branch_ctrl, -- Branch control from control unit
        i_alu_zero => internal_zero_flag, -- Zero flag from ALU
        i_32_immediate => internal_sign_extended_imm, -- Instruction [15-0] after sign extension to 32 bits
        o_next_PC => internal_next_PC -- final fetch output (next PC address)
    );

    -- IMem TODO idk how the FLUFF to do this
    instructionMem : mem
    port map (
        clk => i_clk,
        addr => internal_PC,
        data => (others => '0'),
        we => '0',
        q => internal_inst
    );

    -- 2:1 5bit mux into Rd
    writeMux : mux2t1_5
    port map (
        i_S => internal_reg_dest,
        i_D0 => internal_inst(20 downto 16),
        i_D1 => internal_inst(15 downto 11),
        o_O => internal_rd
    );

    -- Reg file
    registerFile : reg_file
    port map (
        i_CLK => i_clk, -- Clock input
        i_RST => i_reset, -- Reset input
        i_WE => internal_reg_write, -- Write enable input
        i_Rd => internal_rd_value, -- Data value input
        s_Rs => internal_rs, --register selectors
        s_Rd => internal_rd, --register selectors
        s_Rt => internal_rt, --register selectors
        o_Rs => internal_rs_value, 
        o_Rt => internal_rt_value -- Data value output
    );

    -- Control
    controlUnit : control_unit
    port map (
        i_inst => internal_inst(31 downto 26), -- Instruction from Instruction Mem
        o_ALUOp => internal_alu_op, -- ALU Operation TO BE DETERMINED DEPENDING ON HOW THE ALU CONTROL IS COMPRISED
        o_RegDst => internal_reg_dest, -- Signal for rd write
        o_Branch => internal_branch_ctrl, -- Signal for Branch
        o_MemRead => internal_mem_read, -- Signal to read from Memory
        o_MemToReg => internal_mem_to_reg, -- Signal to send Memory data to reg file
        o_MemWrite => internal_mem_write, -- Signal to write to Memory
        o_ALUSrc => internal_alu_src, -- Signal for ALUSrc (0-Reg vs 1-Immediate)
        o_RegWrite => internal_reg_write -- Signal to write to reg
    );

    -- Sign Extender
    signExtender : extender
    port map (
        sign_extend => '1', -- always sign extend
        ext_input => internal_inst(15 downto 0),
        ext_output => internal_sign_extended_imm
    );

    -- ALU Control
    aluControl : alu_control_unit
    port map (
        i_funct => internal_inst(5 downto 0), -- Funct from IMem
        i_ALUOp => internal_alu_op, -- From Main Control Logic: usage => just opcode if instr uses ALU
        o_Sel => internal_alu_sel, -- Signal to select output (See Green Card for selection)
        o_ShiftDir => internal_alu_shiftDir, -- Signal for shift direction (0 == left, 1 == Right)
        o_OverflowEn => internal_alu_overflowEn, -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
        o_ShiftArith => internal_alu_shiftArith, -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
        o_AddSub => internal_alu_addsub -- Signal for Add/Sub (0 == Add, 1 == Sub)
    );

    -- 2:1 32bit mux into ALU
    aluInput2 : mux2t1_N
    port map (
        i_S => internal_alu_src,
        i_D0 => internal_rt_value,
        i_D1 => internal_sign_extended_imm,
        o_O => internal_alu_input2
    );

    -- ALU --
    aluUnit : alu
    port map (
        i_input1 => internal_rs_value, -- Input 1 32 bit input
        i_input2 => internal_alu_input2, -- Input 2 32 bit input
        i_shiftAmt => internal_inst(10 downto 6), -- Shift amount 5 bit input (SHAMT Bits)
        i_sel => internal_alu_sel, -- Select 5 bit input (ALU Control Bits)
        i_addSub => internal_alu_addsub, -- Add/Subtract control bit
        i_shiftDir => internal_alu_shiftDir, -- Shift direction control bit
        i_shiftArith => internal_alu_shiftArith, -- Shift arithmetic control bit
        o_zero => internal_zero_flag, -- Zero flag output
        o_output => internal_alu_output -- Output 32 bit output
    );

    -- Data Memory TODO Make this byte addressable
    dataMemory : mem
    port map (
        clk => i_clk,
        addr => internal_alu_output,
        data => internal_rt_value,
        we => internal_mem_write,
        q => internal_dmem_read
    );

    -- 2:1 32bit mux write back
    muxWriteBack : mux2t1_N
    port map(
        i_S => internal_mem_to_reg,
        i_D0 => internal_dmem_read,
        i_D1 => internal_alu_output,
        o_O => internal_rd_value
    );

end mixed;