library IEEE;
use IEEE.std_logic_1164.all;

package mux_package is
  type thirtytwo_array is array(31 downto 0) of std_logic_vector(31 downto 0);
  type data_array is array(7 downto 0) of std_logic_vector(31 downto 0);
  type half_array is array(3 downto 0) of std_logic_vector(31 downto 0);
  type two_array is array(1 downto 0) of std_logic_vector(31 downto 0);
end mux_package;