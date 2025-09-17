-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
--
-- tb_hazard_detection_unit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple VHDL testbench for the
-- hazard detection unit.
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity tb_hazard_detection_unit is
    generic (
        gCLK_HPER : time := 50 ns
    );
end tb_hazard_detection_unit;

architecture behavior of tb_hazard_detection_unit is

    -- Calculate the clock period as twice the half-period
    constant cCLK_PER : time := gCLK_HPER * 2;

    -- Component declaration for the hazard detection unit
    component hazard_detection_unit
        port (
            i_IF_Rs       : in std_logic_vector(4 downto 0);  -- Rs from IF/ID register
            i_IF_Rt       : in std_logic_vector(4 downto 0);  -- Rt from IF/ID register
            i_EX_Rd       : in std_logic_vector(4 downto 0);  -- Rd from ID/EX register
            i_MEM_Rd      : in std_logic_vector(4 downto 0);  -- Rd from EX/MEM register
            i_Branch_jump : in std_logic;                     -- Branch/Jump control
            o_IF_stall    : out std_logic;                    -- IF/ID stall control
            o_ID_EX_stall : out std_logic;                    -- ID/EX stall control
            o_PC_stall    : out std_logic;                    -- PC stall control
            o_flush_all   : out std_logic                     -- Flush all pipeline registers
        );
    end component;

    -- Temporary signals to connect to the hazard detection unit
    signal s_CLK, s_RST : std_logic := '0';
    signal s_IF_Rs, s_IF_Rt, s_EX_Rd, s_MEM_Rd : std_logic_vector(4 downto 0) := (others => '0');
    signal s_Branch_jump : std_logic := '0';
    signal s_IF_stall, s_ID_EX_stall, s_PC_stall, s_flush_all : std_logic;

begin

    -- Instantiate the hazard detection unit
    DUT : hazard_detection_unit
    port map (
        i_IF_Rs       => s_IF_Rs,
        i_IF_Rt       => s_IF_Rt,
        i_EX_Rd       => s_EX_Rd,
        i_MEM_Rd      => s_MEM_Rd,
        i_Branch_jump => s_Branch_jump,
        o_IF_stall    => s_IF_stall,
        o_ID_EX_stall => s_ID_EX_stall,
        o_PC_stall    => s_PC_stall,
        o_flush_all   => s_flush_all
    );

    -- Clock process
    P_CLK : process
    begin
        s_CLK <= '0';
        wait for gCLK_HPER;
        s_CLK <= '1';
        wait for gCLK_HPER;
    end process;

    -- Testbench process
    P_TB : process
    begin
        -- Reset the system
        s_RST <= '1';
        wait for cCLK_PER;
        s_RST <= '0';
        wait for cCLK_PER;

        -- Test Case 1: No hazard, no branch/jump
        s_IF_Rs       <= "00001"; -- Rs = 1
        s_IF_Rt       <= "00010"; -- Rt = 2
        s_EX_Rd       <= "00011"; -- EX Rd = 3
        s_MEM_Rd      <= "00100"; -- MEM Rd = 4
        s_Branch_jump <= '0';
        wait for cCLK_PER;

        -- Test Case 2: Data hazard (IF_Rs = EX_Rd)
        s_IF_Rs       <= "00011"; -- Rs = 3, matches EX_Rd
        s_IF_Rt       <= "00010"; -- Rt = 2
        s_EX_Rd       <= "00011"; -- EX Rd = 3
        s_MEM_Rd      <= "00100"; -- MEM Rd = 4
        s_Branch_jump <= '0';
        wait for cCLK_PER;

        -- Test Case 3: Data hazard (IF_Rt = MEM_Rd)
        s_IF_Rs       <= "00001"; -- Rs = 1
        s_IF_Rt       <= "00100"; -- Rt = 4, matches MEM_Rd
        s_EX_Rd       <= "00011"; -- EX Rd = 3
        s_MEM_Rd      <= "00100"; -- MEM Rd = 4
        s_Branch_jump <= '0';
        wait for cCLK_PER;

        -- Test Case 4: Branch/Jump (flush all)
        s_IF_Rs       <= "00001"; -- Rs = 1
        s_IF_Rt       <= "00010"; -- Rt = 2
        s_EX_Rd       <= "00011"; -- EX Rd = 3
        s_MEM_Rd      <= "00100"; -- MEM Rd = 4
        s_Branch_jump <= '1';
        wait for cCLK_PER;

        -- Test Case 5: Data hazard and Branch/Jump
        s_IF_Rs       <= "00011"; -- Rs = 3, matches EX_Rd
        s_IF_Rt       <= "00100"; -- Rt = 4, matches MEM_Rd
        s_EX_Rd       <= "00011"; -- EX Rd = 3
        s_MEM_Rd      <= "00100"; -- MEM Rd = 4
        s_Branch_jump <= '1';
        wait for cCLK_PER;

        -- End simulation
        wait;
    end process;

end behavior;