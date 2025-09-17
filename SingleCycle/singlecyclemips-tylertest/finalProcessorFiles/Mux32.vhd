-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Mux32.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 32:1 32 bit mux
--
--
-- NOTES:
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_package.all;


entity Mux32 is
  port(i_S   : in std_logic_vector(4 downto 0);
      i_DMux: in thirtytwo_array;
      MX_Out : out std_logic_vector(31 downto 0));  
end Mux32;

architecture dataflow of Mux32 is

--Couldve used an array and a generate to make this faster...
begin
  MX_Out <= i_DMux(to_integer(unsigned(i_S)));      
end dataflow;
