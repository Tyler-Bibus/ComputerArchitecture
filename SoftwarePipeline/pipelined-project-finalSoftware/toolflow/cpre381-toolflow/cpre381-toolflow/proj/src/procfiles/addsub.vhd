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

entity addsub is
generic(N : integer := 32);
  port(nAdd_Sub : in std_logic;
       iad_X : in std_logic_vector(N-1 downto 0);
       iad_Y : in std_logic_vector(N-1 downto 0);
       oad_S : out std_logic_vector(N-1 downto 0);
       o_C_min1 : out std_logic;
       oad_C : out std_logic);
end addsub;

architecture structural of addsub is
  component rippleadder
  generic(N : integer := 32);
  port(i_C : in std_logic;
       i_X : in std_logic_vector(N-1 downto 0);
       i_Y : in std_logic_vector(N-1 downto 0);
       o_S : out std_logic_vector(N-1 downto 0);
       o_C_min1 : out std_logic;
       o_C : out std_logic);
  end component;

  component mux2t1_N
  generic(N : integer := 32); -- Generic of type integer for input/output data width. Default value is 32.
  port(i_S          : in std_logic;
       i_D0         : in std_logic_vector(N-1 downto 0);
       i_D1         : in std_logic_vector(N-1 downto 0);
       o_O          : out std_logic_vector(N-1 downto 0));
  end component;

  component onecomp
  generic(N : integer := 32);
  port(i_D               : in std_logic_vector(N-1 downto 0);
       o_O                : out std_logic_vector(N-1 downto 0));
  end component;

-- Two internal signals (niy = i_Y ones compliment, asy = add/sub y (selector))
signal niy, asy : std_logic_vector(N-1 downto 0);


begin
  --Create Ones Compliment of i_Y
  onesy : onecomp
  port map(i_D => iad_Y,
          o_O => niy);
  
  --create and use 2:1 mux
  asmux : mux2t1_N
  port map(i_S => nAdd_Sub,
           i_D0 => iad_Y,
           i_D1 => niy,
           o_O => asy);

  -- Add/sub TODO confirm that having the same names for inputs and outputs wont break
  ripadder : rippleadder
  port map(i_C => nAdd_Sub,
           i_X => iad_X,
           i_Y => asy,
           o_S => oad_S,
           o_C_min1 => o_C_min1,
           o_C => oad_C);

end structural;