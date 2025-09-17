-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- reg_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is a N bit register of NDFFs
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;

entity nreg_N is
generic(N : integer := 32);
  port(i_CLK        : in std_logic;     -- Clock input
       i_RST        : in std_logic;     -- Reset input
       i_WEn         : in std_logic;     -- Write enable input
       i_D          : in std_logic_vector(N-1 downto 0);     -- Data value input
       o_Q          : out std_logic_vector(N-1 downto 0));   -- Data value output

end nreg_N;

architecture mixed of nreg_N is
component ndffg is
  port(i_CLK        : in std_logic;     -- Clock input
        i_RST        : in std_logic;     -- Reset input
        i_WE         : in std_logic;     -- Write enable input
        i_D          : in std_logic;     -- Data value input
        o_Q          : out std_logic);   -- Data value output
end component;


begin

  
    -- Instantiate N dffs instances.
  G_NBit_dff: for i in 0 to N-1 generate
    DFFS: ndffg port map(
              i_CLK => i_CLK,
              i_RST => i_RST,
              i_WE => i_WEn,
              i_D => i_D(i),
              o_Q => o_Q(i));
  end generate G_NBit_dff;
  
end mixed;
