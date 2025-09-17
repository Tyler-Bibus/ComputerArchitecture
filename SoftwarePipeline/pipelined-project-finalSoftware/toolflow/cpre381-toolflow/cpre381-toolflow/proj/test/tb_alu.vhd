-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
--
--
-- tb_alu.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a simple VHDL testbench for the
-- ALU for my circuit
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity tb_alu is
    generic (
        gCLK_HPER : time := 50 ns;
        N : integer := 32);
end tb_alu;

architecture behavior of tb_alu is

    -- Calculate the clock period as twice the half-period
    constant cCLK_PER : time := gCLK_HPER * 1;
    component alu
        port (
            i_input1 : in std_logic_vector(31 downto 0);
            i_input2 : in std_logic_vector(31 downto 0);
            i_shiftAmt : in std_logic_vector(4 downto 0);
            i_sel : in std_logic_vector(4 downto 0);
            i_addSub : in std_logic;
            i_shiftDir : in std_logic;
            i_shiftArith : in std_logic;
            o_zero : out std_logic;
            o_output : out std_logic_vector(31 downto 0)
        );
    end component;

    -- Temporary signals to connect to the ALU component.
    signal s_CLK, s_RST : std_logic := '0';
    signal s_input1, s_input2 : std_logic_vector(31 downto 0) := (others => '0');
    signal s_shiftAmt : std_logic_vector(4 downto 0) := (others => '0');
    signal s_sel : std_logic_vector(4 downto 0) := (others => '0');
    signal s_addSub, s_shiftDir, s_shiftArith : std_logic := '0';
    signal s_zero : std_logic;
    signal s_output : std_logic_vector(31 downto 0);

begin

    DUT : alu
    port map(
        i_input1 => s_input1,
        i_input2 => s_input2,
        i_shiftAmt => s_shiftAmt,
        i_sel => s_sel,
        i_addSub => s_addSub,
        i_shiftDir => s_shiftDir,
        i_shiftArith => s_shiftArith,
        o_zero => s_zero,
        o_output => s_output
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
        -- Reset the file
        s_RST <= '1';
        wait for cCLK_PER;
        wait for cCLK_PER;

        ------ ADDER/SUB TESTS -------

        -- Pre-test: Set all inputs and signals to 0
        s_RST <= '0';
        s_input1 <= (others => '0');
        s_input2 <= (others => '0');
        s_sel <= "00000"; -- Default selection
        s_addSub <= '0';
        s_shiftAmt <= (others => '0');
        s_shiftDir <= '0';
        s_shiftArith <= '0';
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- Test addition: 5 + 3 = 8
        s_input1 <= x"00000005"; -- 5 in hexadecimal
        s_input2 <= x"00000003"; -- 3 in hexadecimal
        s_sel <= "00000"; -- Assuming "00000" selects addition in ALU
        s_addSub <= '0'; -- '0' for addition
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- Test subtraction: 10 - 4 = 6
        s_input1 <= x"0000000A"; -- 10 in hexadecimal
        s_input2 <= x"00000004"; -- 4 in hexadecimal
        s_sel <= "00000"; -- Assuming "00000" selects addition/subtraction in ALU
        s_addSub <= '1'; -- '1' for subtraction
        wait for cCLK_PER;
        wait for cCLK_PER;

        ------ SHIFT TESTS -------

        -- Test Shift left logical 1: 5 << 1 = 10
        s_input1 <= x"00000005"; -- 5 in hexadecimal
        s_input2 <= x"00000001"; -- 1 in hexadecimal
        s_sel <= "00001"; -- Assuming "00001" selects shift left logical in ALU
        s_shiftAmt <= "00001"; -- 1 in hexadecimal
        s_shiftDir <= '0'; -- '0' for left shift
        s_shiftArith <= '0'; -- '0' for logical shift
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- Test Shift right logical 1: 10 >> 1 = 5
        s_input1 <= x"0000000A"; -- 10 in hexadecimal
        s_input2 <= x"00000001"; -- 1 in hexadecimal
        s_sel <= "00001"; -- Assuming "00001" selects shift right logical in ALU
        s_shiftAmt <= "00001"; -- 1 in hexadecimal
        s_shiftDir <= '1'; -- '1' for right shift
        s_shiftArith <= '0'; -- '0' for logical shift
        wait for cCLK_PER;
        wait for cCLK_PER;
        
        ------ LOGICAL TESTS -------

        -- Test AND: 5 & 3 = 1
        s_input1 <= x"00000005"; -- 5 in hexadecimal
        s_input2 <= x"00000003"; -- 3 in hexadecimal
        s_sel <= "00100"; -- Assuming "00100" selects AND in ALU
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- test OR: 5 | 3 = 7
        s_input1 <= x"00000005"; -- 5 in hexadecimal
        s_input2 <= x"00000003"; -- 3 in hexadecimal
        s_sel <= "00010"; -- Assuming "00010" selects OR in ALU
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- test NOR: 5 ~| 3 = 0
        s_input1 <= x"00000005"; -- 5 in hexadecimal
        s_input2 <= x"00000003"; -- 3 in hexadecimal
        s_sel <= "00011"; -- Assuming "00011" selects NOR in ALU
        wait for cCLK_PER;
        wait for cCLK_PER;

        -- test XOR: 5 ^ 3 = 6
        s_input1 <= x"00000005"; -- 5 in hexadecimal
        s_input2 <= x"00000003"; -- 3 in hexadecimal
        s_sel <= "00101"; -- Assuming "00101" selects XOR in ALU
        wait for cCLK_PER;
        wait for cCLK_PER;

                -- test XOR: 5 ^ 3 = 6
                s_input1 <= x"FFFFFFFF"; -- 5 in hexadecimal
                s_input2 <= x"FFFFFFFF"; -- 3 in hexadecimal
                s_sel <= "00101"; -- Assuming "00101" selects XOR in ALU
                wait for cCLK_PER;
                wait for cCLK_PER;





        wait;
    end process;

end behavior;