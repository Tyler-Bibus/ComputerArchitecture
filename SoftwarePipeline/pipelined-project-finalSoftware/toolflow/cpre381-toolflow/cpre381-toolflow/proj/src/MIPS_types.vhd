-------------------------------------------------------------------------
-- Author: Braedon Giblin
-- Date: 2022.02.12
-- Files: MIPS_types.vhd
-------------------------------------------------------------------------
-- Description: This file contains a skeleton for some types that 381 students
-- may want to use. This file is guarenteed to compile first, so if any types,
-- constants, functions, etc., etc., are wanted, students should declare them
-- here.
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

package MIPS_types is

  -- Example Constants. Declare more as needed
  constant DATA_WIDTH : integer := 32;
  constant ADDR_WIDTH : integer := 10;

  -- Example record type. Declare whatever types you need here
  type control_t is record
    reg_wr : std_logic;
    reg_to_mem : std_logic;
  end record control_t;

  type thirtytwo_array is array(31 downto 0) of std_logic_vector(31 downto 0);
  type data_array is array(7 downto 0) of std_logic_vector(31 downto 0);
  type half_array is array(3 downto 0) of std_logic_vector(31 downto 0);
  type two_array is array(1 downto 0) of std_logic_vector(31 downto 0);
  type eight_bit_four_array is array(3 downto 0) of std_logic_vector(7 downto 0);
  type sixteen_bit_two_array is array(1 downto 0) of std_logic_vector(15 downto 0);

end package MIPS_types;

package body MIPS_types is
  -- Probably won't need anything here... function bodies, etc.
end package body MIPS_types;
