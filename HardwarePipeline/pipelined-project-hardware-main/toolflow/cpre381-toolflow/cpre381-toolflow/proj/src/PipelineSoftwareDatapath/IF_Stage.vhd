-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- IF_Stage.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an IF Stage module for our top level processor
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity IF_Stage is
  port(i_CLK                : in  std_logic;                         -- Clock input
       i_RST                : in  std_logic;                         -- Reset input
       i_PC_we              : in  std_logic;                         -- PC Write enable                        
       i_branch_jump_ctl    : in  std_logic;                         -- Control signal for branch or jump
       i_branch_jump_addr   : in  std_logic_vector(31 downto 0);     -- Address for branch or jump
       o_next_pc            : out std_logic_vector(31 downto 0);     -- Next PC output
       o_pc_plus4           : out std_logic_vector(31 downto 0));    -- PC+4 output   
end IF_Stage;

architecture structure of IF_Stage is

    -- PC Register --
    component reg_PC is
        generic(N : integer := 32);
          port(i_CLK        : in std_logic;                         -- Clock input
               i_RST        : in std_logic;                         -- Reset input
               i_WEn        : in std_logic;                         -- Write enable input
               i_D          : in std_logic_vector(N-1 downto 0);    -- Data value input
               o_Q          : out std_logic_vector(N-1 downto 0));  -- Data value output
    end component;

    -- 2:1 32 Bit MUX --
    component mux2t1_N is
        generic (N : integer := 32); 
        port (
            i_S : in std_logic;                              -- Select bit
            i_D0 : in std_logic_vector(N - 1 downto 0);      -- 0 Input
            i_D1 : in std_logic_vector(N - 1 downto 0);      -- 1 Input
            o_O : out std_logic_vector(N - 1 downto 0));     -- Output
    end component;

    -- PC+4 Adder --
    component rippleadder                                              
        generic (N : integer := 32);                                    
        port (
            i_C : in std_logic;
            i_X : in std_logic_vector(N - 1 downto 0);
            i_Y : in std_logic_vector(N - 1 downto 0);
            o_S : out std_logic_vector(N - 1 downto 0);
            o_C : out std_logic);
    end component;

    -- Signals --
    signal s_mux_out : std_logic_vector(31 downto 0); -- Jump/Branch or PC+4 MUX Output
    signal s_PC_out  : std_logic_vector(31 downto 0); -- PC Reg Output
    signal s_PCplus4 : std_logic_vector(31 downto 0); -- PC Reg Output
    

begin


    pcReg: reg_PC
    port map (
        i_CLK => i_CLK,         -- Clock input
        i_RST => i_RST,         -- Reset input
        i_WEn => i_PC_we,           -- Write enable input
        i_D => s_mux_out,       -- Data value input
        o_Q => s_PC_out         -- Data value output
    );

    BranchJump_PCplus4_MUX : mux2t1_N
    port map(
        i_S => i_branch_jump_ctl,   -- Branch/Jump Control Signal
        i_D0 => s_PCplus4,          -- PC + 4 Signal
        i_D1 => i_branch_jump_addr, -- Branch/Jump Addres
        o_O => s_mux_out            -- MUX Output Address
    );

    o_next_pc   <= s_PC_out;

    PCplus4 : rippleadder
    port map(
        i_C => '0',         -- Add signal
        i_X => s_PC_out,    -- PC Address
        i_Y => x"00000004", -- 4
        o_S => s_PCplus4,   -- Output PC + 4
        o_C => open
    );

    o_pc_plus4 <= s_PCplus4; -- Stage Output PC + 4

end structure;