-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------

-- ID_EX.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an ID/EX pipeline register
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity ID_EX is
  port(i_CLK            : in  std_logic;
       i_RST            : in  std_logic;
       i_WE             : in  std_logic;

       -- Instruction and data inputs
       i_instruction_data : in  std_logic_vector(31 downto 0);
       i_immediate_data   : in  std_logic_vector(31 downto 0);
       i_rt_data          : in  std_logic_vector(31 downto 0);
       i_rs_data          : in  std_logic_vector(31 downto 0);
       i_rd_addr          : in  std_logic_vector(4 downto 0);
       i_branch_address   : in  std_logic_vector(31 downto 0);
       i_jump_address     : in  std_logic_vector(31 downto 0);
       i_pc_plus4         : in  std_logic_vector(31 downto 0);  

       -- Individual control signal inputs
       i_ALUOp         : in  std_logic_vector(5 downto 0);
       i_BranchCtl     : in  std_logic;
       i_MemRead       : in  std_logic;
       i_MemWrite      : in  std_logic;
       i_ALUSrc        : in  std_logic;
       i_RegWrite      : in  std_logic;
       i_Jump          : in  std_logic;
       i_BranchNE      : in  std_logic;
       i_jal_ctl       : in  std_logic;
       i_jr_ctl        : in  std_logic;
       i_LdExtend      : in  std_logic;
       i_Halt          : in  std_logic;
       i_MemtoReg      : in  std_logic_vector(1 downto 0);

       -- Outputs
       o_instruction_data : out std_logic_vector(31 downto 0);
       o_rs_data          : out std_logic_vector(31 downto 0);
       o_rt_data          : out std_logic_vector(31 downto 0);
       o_rd_addr          : out  std_logic_vector(4 downto 0);  
       o_immediate        : out std_logic_vector(31 downto 0);
       o_branch_address   : out std_logic_vector(31 downto 0);
       o_jump_address     : out std_logic_vector(31 downto 0);
       o_pc_plus4         : out std_logic_vector(31 downto 0);  

       -- Registered control signals
       o_ALUOp         : out std_logic_vector(5 downto 0);
       o_BranchCtl     : out std_logic;
       o_MemRead       : out std_logic;
       o_MemWrite      : out std_logic;
       o_ALUSrc        : out std_logic;
       o_RegWrite      : out std_logic;
       o_Jump          : out std_logic;
       o_BranchNE      : out std_logic;
       o_jal_ctl       : out std_logic;
       o_jr_ctl        : out std_logic;
       o_LdExtend      : out std_logic;
       o_Halt          : out std_logic;
       o_MemtoReg      : out std_logic_vector(1 downto 0));
end ID_EX;

architecture mixed of ID_EX is

  component reg_N is
    generic(N : integer := 32);
    port(i_CLK : in std_logic;
         i_RST : in std_logic;
         i_WEn : in std_logic;
         i_D   : in std_logic_vector(N-1 downto 0);
         o_Q   : out std_logic_vector(N-1 downto 0));
  end component;

  component dffg is
        port(i_CLK        : in std_logic;     -- Clock input
              i_RST        : in std_logic;     -- Reset input
              i_WE         : in std_logic;     -- Write enable input
              i_D          : in std_logic;     -- Data value input
              o_Q          : out std_logic);   -- Data value output
      end component;

begin

  -- Control signal registers
  reg_ALUOp : reg_N
  generic map(N => 6)
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_ALUOp, o_Q => o_ALUOp);
  
  reg_BranchCtl : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_BranchCtl, o_Q => o_BranchCtl);
  
  reg_MemRead : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_MemRead, o_Q => o_MemRead);
  
  reg_MemWrite : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_MemWrite, o_Q => o_MemWrite);
  
  reg_ALUSrc : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_ALUSrc, o_Q => o_ALUSrc);
  
  reg_RegWrite : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_RegWrite, o_Q => o_RegWrite);
  
  reg_Jump : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_Jump, o_Q => o_Jump);
  
  reg_BranchNE : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_BranchNE, o_Q => o_BranchNE);
  
  reg_jal_ctl : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_jal_ctl, o_Q => o_jal_ctl);
  
  reg_jr_ctl : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_jr_ctl, o_Q => o_jr_ctl);
  
  reg_LdExtend : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_LdExtend, o_Q => o_LdExtend);
  
  reg_Halt : dffg
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WE => i_WE, i_D => i_Halt, o_Q => o_Halt);
  
  reg_MemtoReg : reg_N
  generic map(N => 2)
  port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_MemtoReg, o_Q => o_MemtoReg);

  -- Data registers
  reg_instruction : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_instruction_data, o_Q => o_instruction_data);

  reg_PCplus4 : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_pc_plus4, o_Q => o_pc_plus4);

  reg_rs : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_rs_data, o_Q => o_rs_data);

  reg_rt : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_rt_data, o_Q => o_rt_data);

  reg_rd_addr : reg_N
    generic map(N => 5)
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_rd_addr, o_Q => o_rd_addr);

  reg_immediate : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_immediate_data, o_Q => o_immediate);

  reg_branch_address : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_branch_address, o_Q => o_branch_address);

  reg_jump_address : reg_N
    port map(i_CLK => i_CLK, i_RST => i_RST, i_WEn => i_WE, i_D => i_jump_address, o_Q => o_jump_address);


end mixed;
