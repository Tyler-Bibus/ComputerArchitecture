-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux_4.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 4:1 Mux 8 bit
--
--
-- NOTES:
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;


entity mux_4_8bit is
  port(i_S   : in std_logic_vector(1 downto 0);
      i_DMux: in eight_bit_four_array;
      MX_Out : out std_logic_vector(7 downto 0));  
end mux_4_8bit;

architecture dataflow of mux_4_8bit is

--Couldve used an array and a generate to make this faster...
begin
  MX_Out <= i_DMux(to_integer(unsigned(i_S)));      
end dataflow;