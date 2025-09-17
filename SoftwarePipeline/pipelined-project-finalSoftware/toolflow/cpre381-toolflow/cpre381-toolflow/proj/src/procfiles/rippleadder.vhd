-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- rippleadder.vhd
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

entity rippleadder is
generic(N : integer := 32);
  port(i_C : in std_logic;
       i_X : in std_logic_vector(N-1 downto 0);
       i_Y : in std_logic_vector(N-1 downto 0);
       o_S : out std_logic_vector(N-1 downto 0);
       o_C_min1 : out std_logic;
       o_C : out std_logic);
end rippleadder;

architecture structural of rippleadder is
  component fulladder
  port(i_C : in std_logic;
       i_X : in std_logic;
       i_Y : in std_logic;
       o_C : out std_logic;
       o_S : out std_logic);
  end component;

signal internal_C : std_logic_vector(N-1 downto 0);

begin
  -- Create first full adder
  FirstAdd: fulladder port map(
            i_C => i_C,
            i_X => i_X(0),
            i_Y => i_Y(0),
            o_S => o_S(0),
            o_C => internal_C(0)
  );
      -- Instantiate 1 to N-2 invg instances.
  G_NBit_rippleadder: for i in 1 to N-2 generate
    RIPADD: fulladder port map(
              i_C => internal_C(i-1),
            i_X => i_X(i),
            i_Y => i_Y(i),
            o_S => o_S(i),
            o_C => internal_C(i)
    );
  end generate G_NBit_rippleadder;

    o_C_min1 <= internal_C(N-2);

-- Create last Fulladder
  FinalAdd: fulladder port map(
            i_C => internal_C(N-2),
            i_X => i_X(N-1),
            i_Y => i_Y(N-1),
            o_S => o_S(N-1),
            o_C => o_C
  );

end structural;