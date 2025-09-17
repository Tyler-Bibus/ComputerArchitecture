---------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
---------------------------------------------------------------------------


-- onebit32t1mux.vhd
---------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 32:1 one bit mux
--
--
-- NOTES:
---------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--use work.mux_package.all;


entity onebit32t1mux is
  port(i_S        : in std_logic_vector(4 downto 0);
       i_data_in  : in std_logic_vector(31 downto 0);
       o_data_out : out std_logic);  
end onebit32t1mux;

architecture dataflow of onebit32t1mux is


begin

o_data_out <=  i_data_in(0)  when  (i_S = "00000") else 
               i_data_in(1)  when  (i_S = "00001") else 
               i_data_in(2)  when  (i_S = "00010") else
               i_data_in(3)  when  (i_S = "00011") else
               i_data_in(4)  when  (i_S = "00100") else
               i_data_in(5)  when  (i_S = "00101") else
               i_data_in(6)  when  (i_S = "00110") else
               i_data_in(7)  when  (i_S = "00111") else
               i_data_in(8)  when  (i_S = "01000") else
               i_data_in(9)  when  (i_S = "01001") else
               i_data_in(10) when  (i_S = "01010") else
               i_data_in(11) when  (i_S = "01011") else
               i_data_in(12) when  (i_S = "01100") else
               i_data_in(13) when  (i_S = "01101") else
               i_data_in(14) when  (i_S = "01110") else
               i_data_in(15) when  (i_S = "01111") else
               i_data_in(16) when  (i_S = "10000") else
               i_data_in(17) when  (i_S = "10001") else
               i_data_in(18) when  (i_S = "10010") else
               i_data_in(19) when  (i_S = "10011") else
               i_data_in(20) when  (i_S = "10100") else
               i_data_in(21) when  (i_S = "10101") else
               i_data_in(22) when  (i_S = "10110") else
               i_data_in(23) when  (i_S = "10111") else
               i_data_in(24) when  (i_S = "11000") else
               i_data_in(25) when  (i_S = "11001") else
               i_data_in(26) when  (i_S = "11010") else
               i_data_in(27) when  (i_S = "11011") else
               i_data_in(28) when  (i_S = "11100") else
               i_data_in(29) when  (i_S = "11101") else
               i_data_in(30) when  (i_S = "11110") else
               i_data_in(31) when  (i_S = "11111") else
               '0';

end dataflow;