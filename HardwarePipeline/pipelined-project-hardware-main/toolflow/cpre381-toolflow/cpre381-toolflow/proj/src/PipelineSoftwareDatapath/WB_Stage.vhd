-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- WB_Stage.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an WB Stage module for our top level processor
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity WB_Stage is
  port(i_CLK        : in  std_logic;                            -- Clock input
       i_RST        : in  std_logic;                            -- Reset input                        

       -- Instruction and Data Inputs
       i_rd_addr          : in  std_logic_vector(4 downto 0);
       i_rd_data          : in std_logic_vector(31 downto 0);
       i_PCplus4          : in std_logic_vector(31 downto 0);
       i_ALU_data         : in std_logic_vector(31 downto 0);
       i_branch_address   : in std_logic_vector(31 downto 0);
       i_jump_address     : in std_logic_vector(31 downto 0);
       
       -- Individual control signal Inputs
       i_Branch        : in std_logic;
       i_Jump          : in std_logic;
       i_jal_ctl       : in std_logic;
       i_jr_ctl        : in std_logic;
    
       -- Data outputs
       o_Rd_addr          : out std_logic_vector(4 downto 0);
       o_rd_data          : out std_logic_vector(31 downto 0);
       o_branch_jump_addr : out std_logic_vector(31 downto 0);
       
       -- Individual control signal outputs
       o_branch_jump_ctl    : out  std_logic); 
end WB_Stage;

architecture structure of WB_Stage is

    -- JAL MUX --
    component mux2t1_5 is
        generic (N : integer := 5);
        port (
            i_S  : in std_logic;
            i_D0 : in std_logic_vector(N - 1 downto 0);
            i_D1 : in std_logic_vector(N - 1 downto 0);
            o_O  : out std_logic_vector(N - 1 downto 0));
    end component;

    -- 2:1 32 bit mux --
    component mux2t1_N is
        generic (N : integer := 32); 
        port (
            i_S  : in std_logic;
            i_D0 : in std_logic_vector(N - 1 downto 0);
            i_D1 : in std_logic_vector(N - 1 downto 0);
            o_O  : out std_logic_vector(N - 1 downto 0));
    end component;

    -- OR Gate --
    component org2 is
        port(
            i_A  : in std_logic;
            i_B  : in std_logic;
            o_F  : out std_logic);
    end component;

    -- SIGNALS --
    signal s_branch_jump_ctl  : std_logic;
    signal s_jump_mux_out     : std_logic_vector(31 downto 0);

begin

    -- JAL Rd Addr MUX --
    JALAddrMux : mux2t1_5
    port map (
        i_S  => i_jal_ctl,
        i_D0 => i_rd_addr,
        i_D1 => "11111",
        o_O  => o_Rd_addr
    );

    -- JAL Rd Data MUX --
    JALDataMux : mux2t1_N
    port map (
        i_S  => i_jal_ctl,
        i_D0 => i_rd_data,
        i_D1 => i_PCplus4,
        o_O  => o_rd_data
    );

    -- Branch or Jump
    ORGate : org2 
    port map(
            i_A => i_Branch,
            i_B => i_Jump,
            o_F => o_branch_jump_ctl
    );

    -- Jump Address MUX
    JumpMUX : mux2t1_N
    port map (
        i_S  => i_jr_ctl,
        i_D0 => i_jump_address,
        i_D1 => i_ALU_data, 
        o_O  => s_jump_mux_out
    );

    -- Jump/Branch Addr MUX
    JumpBranchMUX : mux2t1_N
    port map (
        i_S  => i_Branch,
        i_D0 => s_jump_mux_out,
        i_D1 => i_branch_address, 
        o_O  => o_branch_jump_addr
    );






end structure;