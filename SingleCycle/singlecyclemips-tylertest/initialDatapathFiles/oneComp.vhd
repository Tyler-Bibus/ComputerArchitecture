-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- oneComp.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: File contains structural version of a Ones Complimentor
--
--
-- NOTES: 


-- 02/01/2025 by TJB::Created
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity onecomp is
  generic(N : integer := 32);
  port(i_D               : in std_logic_vector(N-1 downto 0);
       o_O                : out std_logic_vector(N-1 downto 0));

end onecomp;

architecture structural of onecomp is
  component invg
  port(i_A          : in std_logic;
       o_F          : out std_logic);
  end component;


begin
    -- Instantiate N invg instances.
  G_NBit_invg: for i in 0 to N-1 generate
    MUXI: invg port map(
              i_A     => i_D(i),  -- ith instance's data input hooked up to ith data input.
              o_F      => o_O(i));  -- ith instance's data output hooked up to ith data output.
  end generate G_NBit_invg;
  
end structural;