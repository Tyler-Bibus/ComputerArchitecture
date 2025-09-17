-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- ID_Stage.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an ID Stage module for our top level processor
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity ID_Stage is
  port(i_CLK        : in  std_logic;                            -- Clock input
       i_RST        : in  std_logic;                            -- Reset input                        
       i_idata      : in std_logic_vector(31 downto 0);         -- Full Instruction Input
       i_pc_plus4   : in std_logic_vector(31 downto 0);         -- PC+4 Input   
       i_insert_nop : in  std_logic;                            -- send nop to ID/EX

       -- Writeback Inputs
       i_WB_RegWrite   : in  std_logic;                         -- Reg Write Sigal from WB
       i_WB_Rd_data    : in std_logic_vector(31 downto 0);      -- Reg Data from WB
       i_WB_Rd_addr    : in std_logic_vector(4 downto 0);       -- Reg Address from WB


       -- Instruction and data outputs
       o_immediate_data   : out  std_logic_vector(31 downto 0);  -- Extended Immediate Output 
       o_rt_data          : out  std_logic_vector(31 downto 0);  -- Rt Data Output
       o_rs_data          : out  std_logic_vector(31 downto 0);  -- Rs Data Output
       o_rd_addr          : out  std_logic_vector(4 downto 0);   -- Rs Data Output
       o_branch_addr      : out  std_logic_vector(31 downto 0);  -- Branch Address Output
       o_jump_addr        : out  std_logic_vector(31 downto 0);  -- Jump Address Output

       -- Individual control signal outputs
       o_ALUOp         : out  std_logic_vector(5 downto 0);      -- 
       o_BranchCtl     : out  std_logic;                         -- 
       o_MemRead       : out  std_logic;                         -- 
       o_MemWrite      : out  std_logic;                         -- 
       o_ALUSrc        : out  std_logic;                         -- 
       o_RegWrite      : out  std_logic;                         -- 
       o_Jump          : out  std_logic;                         -- 
       o_BranchNE      : out  std_logic;                         -- 
       o_jal_ctl       : out  std_logic;                         -- 
       o_jr_ctl        : out  std_logic;                         -- 
       o_LdExtend      : out  std_logic;                         -- 
       o_Halt          : out  std_logic;                         -- 
       o_MemtoReg      : out  std_logic_vector(1 downto 0));     -- 
end ID_Stage;

architecture structure of ID_Stage is

    -- Branch Adder
    component rippleadder                       
        generic (N : integer := 32);                                     
        port (
            i_C : in std_logic;
            i_X : in std_logic_vector(N - 1 downto 0);
            i_Y : in std_logic_vector(N - 1 downto 0);
            o_S : out std_logic_vector(N - 1 downto 0);
            o_C : out std_logic);
    end component;

    -- Shifter for Shifting Immediate 
    component barrel_shifter is                                      
        port (                                                          
            i_sh_amt : in std_logic_vector(4 downto 0);
            i_sh_dir : in std_logic;
            i_sh_arith : in std_logic;
            i_data_in : in std_logic_vector(31 downto 0);
            o_data_out : out std_logic_vector(31 downto 0));
    end component;

    -- 2:1 5 bit mux for Rt Address
    component mux2t1_5 is
        generic (N : integer := 5);
        port (
            i_S : in std_logic;
            i_D0 : in std_logic_vector(N - 1 downto 0);
            i_D1 : in std_logic_vector(N - 1 downto 0);
            o_O : out std_logic_vector(N - 1 downto 0));
    end component;

    -- sign extender 16 to 32 bit
    component extender is
        generic (
            input : integer := 16;
            output : integer := 32
        );
        port (
            sign_extend : in std_logic; -- control switch
            ext_input   : in std_logic_vector(input - 1 downto 0);
            ext_output  : out std_logic_vector(output - 1 downto 0));
    end component;

    -- register file
    component reg_file is
        generic (N : integer := 32);
        port (
            i_CLK            : in std_logic;                            -- Clock input
            i_RST            : in std_logic;                            -- Reset input
            i_WE             : in std_logic;                            -- Write enable input
            i_Rd             : in std_logic_vector(N - 1 downto 0);     -- Data value input
            s_Rs, s_Rd, s_Rt : in std_logic_vector(4 downto 0);         --register selectors
            o_Rs, o_Rt       : out std_logic_vector(N - 1 downto 0));   -- Data value output
    end component;

    -- Control Unit
    component control_unit is
        port (
            i_inst          : in std_logic_vector(5 downto 0);  -- Instruction from Instruction Mem
            i_funct         : in std_logic_vector(5 downto 0);  -- function code for jr
            o_ALUOp         : out std_logic_vector(5 downto 0); -- ALU Operation TO BE DETERMINED DEPENDING ON HOW THE ALU CONTROL IS COMPRISED
            o_RegDst        : out std_logic;                    -- Signal for rd write
            o_Branch        : out std_logic;                    -- Signal for Branch
            o_MemRead       : out std_logic;                    -- Signal to read from Memory
            o_MemToReg      : out std_logic_vector(1 downto 0); -- Signal to send Memory data to reg file
            o_MemWrite      : out std_logic;                    -- Signal to write to Memory
            o_ALUSrc        : out std_logic;                    -- Signal for ALUSrc (0-Reg vs 1-Immediate)
            o_RegWrite      : out std_logic;                    -- Signal to write to reg
            o_SignExt       : out std_logic;                    -- signal to sign extend
            o_Jump          : out std_logic;                    -- signal for jump ctl
            o_BranchNE      : out std_logic;                    -- signal for branching when not equal
            o_jal_ctl       : out std_logic;                    -- Control for JAL
            o_jr_ctl        : out std_logic;                    -- control for jump address select (J or JR)
            o_LdExtend      : out std_logic;                    -- Control for LB and LH for their sign extenders
            o_Halt          : out std_logic                     -- Signal halt
        );
    end component;

    
    -- SIGNALS --
    signal s_Rt_mux_out        : std_logic_vector(4 downto 0);     -- Address MUX Output
    signal s_extender_out   : std_logic_vector(31 downto 0);    -- Extender Output
    signal s_jump_addr      : std_logic_vector(31 downto 0);    -- Jump Address 
    signal s_sign_ext       : std_logic;                        -- Sign Extension Control
    signal s_shiftedImm     : std_logic_vector(31 downto 0);    -- Shifted Immediate
    signal s_RegDst         : std_logic;                        -- Rt Address Control 

    signal s_rs_data        : std_logic_vector(31 downto 0);    -- rs from reg file
    signal s_rt_data        : std_logic_vector(31 downto 0);    -- rt from reg file
    signal s_idata          : std_logic_vector(31 downto 0);    -- instruction (after determining if we should insert nop)
    signal s_shifted_jump_imm : std_logic_vector(31 downto 0);


begin

    s_idata <= i_idata when i_insert_nop = '0' else x"00000000";

    -- Control
    controlUnit : control_unit
    port map (
        i_inst     => s_idata(31 downto 26),    -- Instruction from Instruction Mem
        i_funct    => s_idata(5 downto 0),      --funct from instruciton
        o_ALUOp    => o_ALUOp,                  -- ALU Operation 
        o_RegDst   => s_RegDst,                 -- Signal for rd write
        o_Branch   => o_BranchCtl,              -- Signal for Branch
        o_MemRead  => o_MemRead,                -- Signal to read from Memory
        o_MemToReg => o_MemtoReg,               -- Signal to send Memory data to reg file
        o_MemWrite => o_MemWrite,               -- Signal to write to Memory
        o_ALUSrc   => o_ALUSrc,                 -- Signal for ALUSrc (0-Reg vs 1-Immediate)
        o_RegWrite => o_RegWrite,               -- Signal to write to reg
        o_Jump     => o_Jump,
        o_BranchNE => o_BranchNE,
        o_jal_ctl  => o_jal_ctl,
        o_jr_ctl   => o_jr_ctl,
        o_SignExt  => s_sign_ext,               -- signal to sign extend
        o_LdExtend => o_LdExtend,
        o_Halt     => o_Halt
    );


    -- Sign Extender
    signExtender : extender
    port map (
        sign_extend => s_sign_ext,              -- Sign Extended Control Signal
        ext_input => s_idata(15 downto 0),      -- Immediate Value from Instruction
        ext_output => s_extender_out            -- Extended Immediate 
    );

    -- ID Immediate Output Signal
    o_immediate_data <= s_extender_out;

    -- Shifter for jump 
    barrel_shifter_jump_addr : barrel_shifter port map(
        i_sh_amt => b"00010",
        i_sh_dir => '0',
        i_sh_arith => '0',
        i_data_in => "000000" & s_idata(25 downto 0),
        o_data_out => s_shifted_jump_imm
    );

    -- Shifter for branch
    barrel_shifter_branch_addr : barrel_shifter port map(
        i_sh_amt => b"00010",
        i_sh_dir => '0',
        i_sh_arith => '0',
        i_data_in => s_extender_out,
        o_data_out => s_shiftedImm
    );

    -- Jump Address Output
    o_jump_addr <= i_pc_plus4(31 downto 28) & s_shifted_jump_imm(27 downto 0); -- TODO This is incorrect, we need to pull from alu out?

    -- Adder for Branch Address
    BranchAddrAdder : rippleadder
    port map(
    i_C => '0',
    i_X => i_pc_plus4,
    i_Y => s_shiftedImm,
    o_S => o_branch_addr,
    o_C => open
    );

    -- 2:1 5bit First Rt Mux
    RtMux : mux2t1_5
    port map (
        i_S => s_RegDst,
        i_D0 => s_idata(20 downto 16),
        i_D1 => s_idata(15 downto 11),
        o_O => s_Rt_mux_out
    );

    o_rd_addr <= s_Rt_mux_out when i_insert_nop = '0' else "00000"; -- Set output Rd Address to Rt MUX Out (or insert nop)
       
    -- Reg file
    registerFile : reg_file
    port map (
        i_CLK => i_CLK,               -- Clock input
        i_RST => i_RST,               -- Reset input
        i_WE => i_WB_RegWrite,        -- Write enable input from WB
        i_Rd => i_WB_Rd_data,         -- Data value input from WB
        s_Rs => s_idata(25 downto 21),-- Rs Address from Instruction
        s_Rd => i_WB_Rd_addr,         -- Register Address from WB
        s_Rt => s_idata(20 downto 16),-- Rt Address from Instruction
        o_Rs => s_rs_data,            -- Rs Data value output
        o_Rt => s_rt_data             -- Rt Data value output
    );
     
    o_rs_data <= s_rs_data when i_insert_nop = '0' else x"00000000"; -- set rs data to rs unless we are inserting a nop
    o_rt_data <= s_rt_data when i_insert_nop = '0' else x"00000000"; -- set rs data to rs unless we are inserting a nop

end structure;