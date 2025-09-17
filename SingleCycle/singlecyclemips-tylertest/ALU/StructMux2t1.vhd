-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- StructMux2t1.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: File contains structural version of a 2:1 multiplexor
--
--
-- NOTES: 


-- 02/01/2025 by TJB::Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity mux2t1 is

  port(i_D0               : in std_logic;
       i_D1               : in std_logic;
       o_O                : out std_logic;
       i_S                : in std_logic);

end mux2t1;

architecture structural of mux2t1 is
  component andg2
    port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);
  end component;

  component invg
  port(i_A          : in std_logic;
       o_F          : out std_logic);
  end component;

  component org2
  port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);
  end component;

  signal sNot, andGate1, andGate2 : std_logic;

begin
  inv1: invg
  port map(i_A => i_S, o_F => sNot);

  and1: andg2
  port map(i_A => sNot, i_B => i_D0, o_F => andGate1);

  and2: andg2
  port map(i_A => i_S, i_B => i_D1, o_F => andGate2);

  orOut: org2
  port map(i_A => andGate1, i_B => andGate2, o_F => o_O);
  
end structural;