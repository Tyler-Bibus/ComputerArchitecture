-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- alu.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a basic alu
--
--
-- NOTES:
-------------------------------------------------------------------------

-- IMPORTS --
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

-- ALU Declaration --
entity alu is
    port (
        i_input1 : in std_logic_vector(31 downto 0);        -- Input 1 32 bit input
        i_input2 : in std_logic_vector(31 downto 0);        -- Input 2 32 bit input
        i_shiftAmt : in std_logic_vector(4 downto 0);       -- Shift amount 5 bit input (SHAMT Bits)
        i_sel : in std_logic_vector(4 downto 0);            -- Select 5 bit input (ALU Control Bits)
        i_addSub : in std_logic;                            -- Add/Subtract control bit
        i_shiftDir : in std_logic;                          -- Shift direction control bit
        i_shiftArith : in std_logic;                        -- Shift arithmetic control bit
        o_zero : out std_logic;                             -- Zero flag output
        o_overflow : out std_logic;                         -- Overflow flag
        o_output : out std_logic_vector(31 downto 0)        -- Output 32 bit output
    );
end alu;

-- Define Mixed (all sub components) --

architecture mixed of alu is
    component invg is
        port (
            i_A : in std_logic;
            o_F : out std_logic);
    end component;

    component mux_4 is
        port (
            i_S : in std_logic_vector(1 downto 0); -- Select
            i_DMux : in half_array; -- Input
            MX_Out : out std_logic_vector(31 downto 0) -- Output
        );
    end component;

    component mux_8 is
        port (
            i_S : in std_logic_vector(2 downto 0);
            i_DMux : in data_array;
            MX_Out : out std_logic_vector(31 downto 0)
        );
    end component;

    component org2 is
        port (
            i_A : in std_logic;
            i_B : in std_logic;
            o_F : out std_logic);
    end component;

    component xorg2 is
        port (
            i_A : in std_logic;
            i_B : in std_logic;
            o_F : out std_logic);
    end component;

    component andg2 is
        port (
            i_A : in std_logic;
            i_B : in std_logic;
            o_F : out std_logic);
    end component;

    component rippleadder is
        generic (N : integer := 32);
        port (
            i_C : in std_logic;
            i_X : in std_logic_vector(N - 1 downto 0);
            i_Y : in std_logic_vector(N - 1 downto 0);
            o_S : out std_logic_vector(N - 1 downto 0);
            o_C : out std_logic);
    end component;

    component barrel_shifter is
        port (
            i_sh_amt : in std_logic_vector(4 downto 0);
            i_sh_dir : in std_logic;
            i_sh_arith : in std_logic;
            i_data_in : in std_logic_vector(31 downto 0);
            o_data_out : out std_logic_vector(31 downto 0)
        );
    end component;

    component addsub is
    generic(N : integer := 32);
        port(nAdd_Sub : in std_logic;
            iad_X : in std_logic_vector(N-1 downto 0);
            iad_Y : in std_logic_vector(N-1 downto 0);
            oad_S : out std_logic_vector(N-1 downto 0);
            o_C_min1 : out std_logic;
            oad_C : out std_logic);
    end component;

    -- Declare signals --

    signal internal_and : std_logic_vector(31 downto 0);
    signal internal_or : std_logic_vector(31 downto 0);
    signal internal_xor : std_logic_vector(31 downto 0);
    signal internal_nor : std_logic_vector(31 downto 0);
    signal internal_adder : std_logic_vector(31 downto 0);
    signal internal_shift : std_logic_vector(31 downto 0);
    signal internal_shiftAmt : std_logic_vector(31 downto 0);
    signal internal_carry : std_logic;
    signal internal_carry_min1 : std_logic;
    signal internal_negative_flag : std_logic;
    signal internal_four_mux_inputs : half_array := (others => (others => '0')); -- Holds input for 4 mux
    signal internal_zero_ext_shamt : std_logic_vector(31 downto 0);
    signal internal_eight_mux_inputs : data_array := (others => (others => '0')); -- Holds input for 8 mux

begin

    -- Instantiate all sub components --

    -- Instantiate 32 and gates
    G_AND : for i in 0 to 31 generate
        ANDG : andg2 port map(
            i_A => i_input1(i),
            i_B => i_input2(i),
            o_F => internal_and(i)
        );
    end generate;

    -- Instantiate 32 or gates
    G_OR : for i in 0 to 31 generate
        ORG : org2 port map(
            i_A => i_input1(i),
            i_B => i_input2(i),
            o_F => internal_or(i)
        );
    end generate;

    -- Instantiate 32 inverse gates to invert or gates
    G_INV : for i in 0 to 31 generate
        INVGATE : invg port map(
            i_A => internal_or(i),
            o_F => internal_nor(i)
        );
    end generate;

    -- Instantiate 32 xor gates
    G_XOR : for i in 0 to 31 generate
        XORG : xorg2 port map(
            i_A => i_input1(i),
            i_B => i_input2(i),
            o_F => internal_xor(i)
        );
    end generate;

    -- Instantiate a single 32-bit add/sub unit
    ADD_SUB_UNIT : addsub
        port map (
        nAdd_Sub => i_addSub,
        iad_X => i_input1,
        iad_Y => i_input2,
        oad_S => internal_adder,
        o_C_min1 => internal_carry_min1,
        oad_C => internal_carry
    );

    -- Set 4:1 Mux internal_four_mux_inputs

    --internal_zero_ext_shamt <= (others => '0');
    --internal_zero_ext_shamt(4 downto 0) <= i_shiftAmt;

    internal_zero_ext_shamt <= std_logic_vector(resize(unsigned(i_shiftAmt), 32));

    internal_four_mux_inputs(0) <= internal_zero_ext_shamt;
    internal_four_mux_inputs(1) <= i_input1;
    internal_four_mux_inputs(2) <= (4 => '1', others => '0');
    internal_four_mux_inputs(3) <= (others => '0');

    -- Instantiate 4:1 Mux, shamt, in2, 16, 0
    G_MUX_4 : mux_4 port map(
        i_S => i_sel(4 downto 3),
        i_DMux => internal_four_mux_inputs,
        MX_Out => internal_shiftAmt
    );

    -- Instantiate 32bit barrel shifter
    G_BARREL_SHIFTER : barrel_shifter port map(
        i_sh_amt => internal_shiftAmt(4 downto 0),
        i_sh_dir => i_shiftDir,
        i_sh_arith => i_shiftArith,
        i_data_in => i_input2,
        o_data_out => internal_shift
    );

    -- Set zero flag by checking if all bits of the adder's output are zero
    o_zero <= '1' when internal_adder = x"00000000" else '0';

    -- Set internal negative flag by checking if the most significant bit of the adder's output is 1
    internal_negative_flag <= (internal_adder(31)) xor (o_overflow); -- This will be used for comparative statements! (SLT)

    -- TODO (Add without unsigned)
    -- set Overflow flag by checking if the carry out of the adder is different from the carry in
    o_overflow <= internal_carry xor internal_carry_min1;

    -- Set up output array for 8:1 Mux
    internal_eight_mux_inputs(0) <= internal_adder;
    internal_eight_mux_inputs(1) <= internal_shift;
    internal_eight_mux_inputs(2) <= internal_or;
    internal_eight_mux_inputs(3) <= internal_nor;
    internal_eight_mux_inputs(4) <= internal_and;
    internal_eight_mux_inputs(5) <= internal_xor;
    internal_eight_mux_inputs(6) <= (31 downto 1 => '0') & internal_negative_flag;
    internal_eight_mux_inputs(7) <= (others => '0');


    --  Instantiate 8:1 Mux
    G_MUX : mux_8 port map(
        i_S => i_sel(2 downto 0),
        i_DMux => internal_eight_mux_inputs,
        MX_Out => o_output
    );

end mixed;