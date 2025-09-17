-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- mux_4.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 4:1 Mux
--
--
-- NOTES:
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.mux_package.all;


entity mux_4 is
  port(i_S   : in std_logic_vector(1 downto 0);
      i_DMux: in half_array;
      MX_Out : out std_logic_vector(31 downto 0));  
end mux_4;

architecture dataflow of mux_4 is

--Couldve used an array and a generate to make this faster...
begin
  MX_Out <= i_DMux(to_integer(unsigned(i_S)));      
end dataflow;
