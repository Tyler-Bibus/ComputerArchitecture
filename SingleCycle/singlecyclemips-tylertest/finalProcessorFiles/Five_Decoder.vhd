-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- Five_Decoder.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains an implementation of a 5:32 decoder
--
--
-- NOTES:
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity Five_Decoder is
generic(N : integer := 5;  --input
        O : integer := 32); --output
  port(i_S   : in std_logic_vector(N-1 downto 0);
      o_O     : out std_logic_vector(O-1 downto 0);
      i_En : in std_logic);  
end Five_Decoder;

architecture dataflow of Five_Decoder is

--This is so bad looking...
--Maybe a bit shift would've been appropriate...
begin
  o_O(0) <= i_En and (not i_S(0)) and (not i_S(1)) and (not i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(1) <= i_En and (i_S(0)) and (not i_S(1)) and (not i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(2) <= i_En and (not i_S(0)) and (i_S(1)) and (not i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(3) <= i_En and (i_S(0)) and (i_S(1)) and (not i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(4) <= i_En and (not i_S(0)) and (not i_S(1)) and (i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(5) <= i_En and (i_S(0)) and (not i_S(1)) and (i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(6) <= i_En and (not i_S(0)) and (i_S(1)) and (i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(7) <= i_En and (i_S(0)) and (i_S(1)) and (i_S(2)) and (not i_S(3)) and (not i_S(4));
  o_O(8) <= i_En and (not i_S(0)) and (not i_S(1)) and (not i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(9) <= i_En and (i_S(0)) and (not i_S(1)) and (not i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(10) <= i_En and (not i_S(0)) and (i_S(1)) and (not i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(11) <= i_En and (i_S(0)) and (i_S(1)) and (not i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(12) <= i_En and (not i_S(0)) and (not i_S(1)) and (i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(13) <= i_En and (i_S(0)) and (not i_S(1)) and (i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(14) <= i_En and (not i_S(0)) and (i_S(1)) and (i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(15) <= i_En and (i_S(0)) and (i_S(1)) and (i_S(2)) and (i_S(3)) and (not i_S(4));
  o_O(16) <= i_En and (not i_S(0)) and (not i_S(1)) and (not i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(17) <= i_En and (i_S(0)) and (not i_S(1)) and (not i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(18) <= i_En and (not i_S(0)) and (i_S(1)) and (not i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(19) <= i_En and (i_S(0)) and (i_S(1)) and (not i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(20) <= i_En and (not i_S(0)) and (not i_S(1)) and (i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(21) <= i_En and (i_S(0)) and (not i_S(1)) and (i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(22) <= i_En and (not i_S(0)) and (i_S(1)) and (i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(23) <= i_En and (i_S(0)) and (i_S(1)) and (i_S(2)) and (not i_S(3)) and (i_S(4));
  o_O(24) <= i_En and (not i_S(0)) and (not i_S(1)) and (not i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(25) <= i_En and (i_S(0)) and (not i_S(1)) and (not i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(26) <= i_En and (not i_S(0)) and (i_S(1)) and (not i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(27) <= i_En and (i_S(0)) and (i_S(1)) and (not i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(28) <= i_En and (not i_S(0)) and (not i_S(1)) and (i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(29) <= i_En and (i_S(0)) and (not i_S(1)) and (i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(30) <= i_En and (not i_S(0)) and (i_S(1)) and (i_S(2)) and (i_S(3)) and (i_S(4));
  o_O(31) <= i_En and (i_S(0)) and (i_S(1)) and (i_S(2)) and (i_S(3)) and (i_S(4));
end dataflow;
