-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------
-- fetch.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: Mixed fetch unit (blackbox). Takes PC and associated control signals and outputs the new PC
--
--
-- NOTES: 
-- 03/13/2025 by TJB::Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity fetch is
  port (
    i_PC : in std_logic_vector(31 downto 0); -- The last PC address
    i_init_jump_address : in std_logic_vector(25 downto 0); -- The jump address (instruction [25 - 0])
    i_control_jump : in std_logic; -- Jump control from control unit
    i_control_jr   : in std_logic; -- Jump address chooser (inst or alu)
    i_alu_out      : in std_logic_vector(31 downto 0);
    i_control_branch : in std_logic; -- Branch control from control unit
    i_control_branchne : in std_logic; --Branch not equal control
    i_alu_zero : in std_logic; -- Zero flag from ALU
    i_32_immediate : in std_logic_vector(31 downto 0); -- Instruction [15-0] after sign extension to 32 bits
    o_pc_plus4   : out std_logic_vector(31 downto 0); -- pc plus 4 for JAL
    o_next_PC : out std_logic_vector(31 downto 0) -- final fetch output (next PC address)
  );
end fetch;

architecture mixed of fetch is

  component rippleadder
    generic (N : integer := 32);
    port (
      i_C : in std_logic;
      i_X : in std_logic_vector(N - 1 downto 0);
      i_Y : in std_logic_vector(N - 1 downto 0);
      o_S : out std_logic_vector(N - 1 downto 0);
      o_C : out std_logic);
  end component;

  component barrel_shifter
    port (
      i_sh_amt : in std_logic_vector(4 downto 0); -- Shift amount
      i_sh_dir : in std_logic; -- Shift Direction (0=left, 1=right)
      i_sh_arith : in std_logic; -- Shift Arithmetic (0=logical, 1=arithmetic)
      i_data_in : in std_logic_vector(31 downto 0); -- Data In
      o_data_out : out std_logic_vector(31 downto 0)); -- Data Out
  end component;

  component andg2
    port (
      i_A : in std_logic;
      i_B : in std_logic;
      o_F : out std_logic
    );
  end component;

  component mux_2
    port (
      i_S : in std_logic_vector(0 downto 0);
      i_DMux : in two_array;
      MX_Out : out std_logic_vector(31 downto 0));
  end component;

  signal internal_PCplus4 : std_logic_vector(31 downto 0); -- PC + 4
  signal internal_jump_address : std_logic_vector(31 downto 0); -- Jump address after shifting left 2 and concatinating with PC+4[31-28]
  signal internal_shifted_branch : std_logic_vector(31 downto 0); -- Holds the branch offset after being shifted left 2 -> Adder
  signal internal_shifted_jump_address : std_logic_vector(31 downto 0); -- Jump address after shifting left 2 before concatingation
  signal internal_branch_address : std_logic_vector(31 downto 0); -- Holds the final branch address after being added with PC + 4
  signal internal_first_mux_out : std_logic_vector(31 downto 0); -- Holds the first muxes output before final output
  signal internal_first_mux_select : std_logic_vector(0 downto 0); -- First Mux control signal
  signal internal_first_mux_inputs : two_array := (others => (others => '0')); -- Holds the inputs for the first mux
  signal internal_second_mux_inputs : two_array := (others => (others => '0')); -- Holds the inputs for the second mux
  signal internal_jump_control : std_logic_vector(0 downto 0) := (others => '0');
  signal zero_extended_jump : std_logic_vector(31 downto 0); -- Jump address zero extended to 32 bits
  signal internal_branch_condition : std_logic; -- Used for branch/bne, this & branch_control determines if we are branching
  signal internal_final_jump_address : std_logic_vector(31 downto 0); -- final jump address
  signal internal_jump_mux_input : two_array;
  signal internal_vector_jr_ctl : std_logic_vector(0 downto 0);

begin

  -- Adder for PC+4
  plus4 : rippleadder
  port map(
  i_C => '0',
  i_X => i_PC,
  i_Y => x"00000004",
  o_S => internal_PCplus4,
  o_C => open
  );

  -- Zero extend jump address to 32 bits

  --Old zero extend
  --zero_extended_jump <= (others => '0');
  --zero_extended_jump(25 downto 0) <= i_init_jump_address;

  -- New zero extend
  zero_extended_jump <= std_logic_vector(resize(unsigned(i_init_jump_address), 32));

  -- Jump SLL 2
  jumpShifter : barrel_shifter
  port map(
    i_sh_amt => "00010",
    i_sh_dir => '0',
    i_sh_arith => '0',
    i_data_in => zero_extended_jump,
    o_data_out => internal_shifted_jump_address
  );

  -- Concatenate PC+4[31-28] with Jump address [27-0]
  internal_jump_address <= internal_PCplus4(31 downto 28) & internal_shifted_jump_address(27 downto 0);
  o_pc_plus4 <= internal_PCplus4;

  -- Branch IMM SLL 2
  --Insert Barrel Shifter
  branchShifter : barrel_shifter
  port map(
    i_sh_amt => "00010",
    i_sh_dir => '0',
    i_sh_arith => '0',
    i_data_in => i_32_immediate,
    o_data_out => internal_shifted_branch
  );

  -- Branch + PC -> internal_branch_address
  branchAdd : rippleadder
  port map(
    i_C => '0',
    i_X => internal_PCplus4,
    i_Y => internal_shifted_branch,
    o_S => internal_branch_address,
    o_C => open
  );

  internal_branch_condition <= (i_control_branchne and (not i_alu_zero)) or (i_alu_zero and (not i_control_branchne));

  -- CU_Branch + ALU_zero -> Mux 1 selector
  andGate : andg2
  port map(
    i_A => i_control_branch,
    i_B => internal_branch_condition,
    o_F => internal_first_mux_select(0)
  );

  internal_first_mux_inputs(0) <= internal_PCplus4;
  internal_first_mux_inputs(1) <= internal_branch_address;

  firstMux : mux_2
  port map(
    i_S => internal_first_mux_select,
    i_DMux => internal_first_mux_inputs,
    MX_Out => internal_first_mux_out
  );

  -- Get final jump address
  internal_jump_mux_input(0) <= internal_jump_address;
  internal_jump_mux_input(1) <= i_alu_out;

  internal_vector_jr_ctl(0) <= i_control_jr;

  -- Final Mux -> Out
  jumpMux : mux_2
  port map(
    i_S => internal_vector_jr_ctl,
    i_DMux => internal_jump_mux_input,
    MX_Out => internal_final_jump_address
  );


  internal_second_mux_inputs(0) <= internal_first_mux_out;
  internal_second_mux_inputs(1) <= internal_final_jump_address;

  internal_jump_control(0) <= i_control_jump;

    -- Final Mux -> Out
  finalMux : mux_2
  port map(
    i_S => internal_jump_control,
    i_DMux => internal_second_mux_inputs,
    MX_Out => o_next_PC
  );


end mixed;