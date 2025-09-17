-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering - EE Student
-- Iowa State University
-------------------------------------------------------------------------


-- tb_barrel_shifter.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a testbench of a barrel shifter
--
--
-- NOTES:
-- 3/26/25 by Travis Jakl
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_barrel_shifter is
    generic(gCLK_HPER   : time := 50 ns);
end tb_barrel_shifter;

architecture structural of tb_barrel_shifter is

    -- Component declaration
    component barrel_shifter
        port( i_sh_amt   : in std_logic_vector(4 downto 0);
              i_sh_dir   : in std_logic;
              i_sh_arith : in std_logic;
              i_data_in  : in std_logic_vector(31 downto 0);
              o_data_out : out std_logic_vector(31 downto 0));
    end component;

    constant cCLK_PER  : time := gCLK_HPER * 2;

    -- Signals
    signal s_sh_amt   : std_logic_vector(4 downto 0);
    signal s_sh_dir   : std_logic;
    signal s_sh_arith : std_logic;
    signal s_data_in  : std_logic_vector(31 downto 0);
    signal s_data_out : std_logic_vector(31 downto 0);

begin
    -- DUT instantiation
    DUT: barrel_shifter port map (
        i_sh_amt   => s_sh_amt,
        i_sh_dir   => s_sh_dir,
        i_sh_arith => s_sh_arith,
        i_data_in  => s_data_in,
        o_data_out => s_data_out
    );

    -- Stimulus process
    process
    begin

        -- Test shift right by 1 => 5
        s_data_in <= x"0000000A";
        s_sh_amt <= "00001";
        s_sh_dir   <= '1';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        -- Test case 1: Left shift by 1
        s_data_in  <= x"0000FFFF";
        s_sh_amt   <= "00001";
        s_sh_dir   <= '0';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        -- Test case 1: Left shift by 2
        s_data_in  <= x"0000FFFF";
        s_sh_amt   <= "00010";
        s_sh_dir   <= '0';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        -- Test case 1: Left logical shift by 20 
        s_data_in  <= x"0000FFFF";
        s_sh_amt   <= "10100";
        s_sh_dir   <= '0';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        -- Test case 1: Left arithmetic shift by 20 
        s_data_in  <= x"0000FFFF";
        s_sh_amt   <= "10100";
        s_sh_dir   <= '0';
        s_sh_arith <= '1';
        wait for cCLK_PER;
        
        -- Test case 2: Right logical shift by 2
        s_data_in  <= x"F02050DF";
        s_sh_amt   <= "00010";
        s_sh_dir   <= '1';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        

        -- Test case 3: Right arithmetic shift by 3
        s_data_in  <= x"F02050DF";
        s_sh_amt   <= "00011";
        s_sh_dir   <= '1';
        s_sh_arith <= '1';
        wait for cCLK_PER;
        
        -- Test case 4: No shift
        s_data_in  <= x"12345678";
        s_sh_amt   <= "00000";
        s_sh_dir   <= '0';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        -- Test case 5: Max shift left
        s_data_in  <= x"00000001";
        s_sh_amt   <= "11111";
        s_sh_dir   <= '0';
        s_sh_arith <= '0';
        wait for cCLK_PER;

        -- End simulation
        wait;
    end process;

end structural;
