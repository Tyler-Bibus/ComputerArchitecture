-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
--
--
-- tb_fetch.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple VHDL testbench for the
-- fetch logic
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_fetch is
    generic (
        gCLK_HPER : time := 50 ns;
        N : integer := 32);
end tb_fetch;

architecture behavior of tb_fetch is

    -- Calculate the clock period as twice the half-period
    constant cCLK_PER : time := gCLK_HPER * 1;
    component fetch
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

    -- Temporary signals to connect to the fetch component.
    signal s_CLK, s_RST : std_logic := '0';
    signal s_PC : std_logic_vector(31 downto 0) := (others => '0');
    signal s_init_jump_address : std_logic_vector(25 downto 0) := (others => '0');
    signal s_control_jump, s_control_branch, s_alu_zero : std_logic := '0';
    signal s_32_immediate : std_logic_vector(31 downto 0) := (others => '0');
    signal s_next_PC : std_logic_vector(31 downto 0) := (others => '0');

begin

    DUT : fetch
    port map(
        i_PC => s_PC,
        i_init_jump_address => s_init_jump_address,
        i_control_jump => s_control_jump,
        i_control_branch => s_control_branch,
        i_alu_zero => s_alu_zero,
        i_32_immediate => s_32_immediate,
        o_next_PC => s_next_PC
    );

    -- This process sets the clock value (low for gCLK_HPER, then high
    -- for gCLK_HPER). Absent a "wait" command, processes restart 
    -- at the beginning once they have reached the final statement.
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

        -- Set all signals to 0 --
        s_PC <= (others => '0');
        s_init_jump_address <= (others => '0');
        s_control_jump <= '0';
        s_control_branch <= '0';
        s_alu_zero <= '0';
        s_32_immediate <= (others => '0');
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- PC + 4 TESTS (BASIC) --
        -- Set PC to a normal number and ensure PC + 4 is calculated correctly
        s_PC <= x"00000010"; -- Set PC to 16 (hexadecimal 10)
        s_control_jump <= '0'; -- Disable jump control
        s_control_branch <= '0'; -- Disable branch control
        wait for cCLK_PER;


        -- Increment pc by 4 again
        wait for cCLK_PER;

        -- TEST JUMPING --
        -- set jump address to 0x000000F0 and jump
        s_init_jump_address <= "00000000000000000011110000";
        s_control_jump <= '1';
        wait for cCLK_PER;

        -- set jump address to 0x00000010 and jump
        s_init_jump_address <= "00000000000000000000010000";
        s_control_jump <= '1';
        wait for cCLK_PER;

        -- TEST BRANCHING --
        --clear jump control
        s_control_jump <= '0';

        -- set branch immediate to 0x00000040 and branch
        s_32_immediate <= x"00000040";
        s_control_branch <= '1';
        s_alu_zero <= '1';
        wait for cCLK_PER;

        -- set branch immediate to -64 and branch
        s_32_immediate <= x"FFFFFFC0";
        s_control_branch <= '1';
        s_alu_zero <= '1';
        wait for cCLK_PER;

        wait;
    end process;

end behavior;