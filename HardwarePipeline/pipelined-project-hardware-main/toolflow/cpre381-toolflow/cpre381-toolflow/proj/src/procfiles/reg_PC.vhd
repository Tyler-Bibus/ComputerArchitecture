-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- reg_N.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is a N bit register of DFFs
--
--
-------------------------------------------------------------------------
library IEEE;
use IEEE.std_logic_1164.all;

entity reg_PC is
generic(N : integer := 32);
  port(i_CLK        : in std_logic;     -- Clock input
       i_RST        : in std_logic;     -- Reset input
       i_WEn         : in std_logic;     -- Write enable input
       i_D          : in std_logic_vector(N-1 downto 0);     -- Data value input
       o_Q          : out std_logic_vector(N-1 downto 0));   -- Data value output

end reg_PC;

architecture mixed of reg_PC is
component dffg is
  port(i_CLK        : in std_logic;     -- Clock input
        i_RST        : in std_logic;     -- Reset input
        i_WE         : in std_logic;     -- Write enable input
        i_D          : in std_logic;     -- Data value input
        o_Q          : out std_logic);   -- Data value output
end component;

signal pcbit : std_logic; -- used to calculate pc bit value

begin

  
    -- Instantiate N dffs instances.
  G_NBit_dff: for i in 0 to 21 generate
    DFFS: dffg port map(
              i_CLK => i_CLK,
              i_RST => i_RST,
              i_WE => i_WEn,
              i_D => i_D(i),
              o_Q => o_Q(i));
  end generate G_NBit_dff;

    pcbit <= i_D(22) or i_RST;

  -- Bit 22 (0x0040000)
  pcDff : dffg port map (
    i_CLK => i_CLK,
    i_RST => '0',
    i_WE => i_WEn,
    i_D => pcbit,
    o_Q => o_Q(22)
  );

  -- Generate remaining dff bits
  G_NBit_dff2: for i in 23 to 31 generate
    DFFS: dffg port map(
              i_CLK => i_CLK,
              i_RST => i_RST,
              i_WE => i_WEn,
              i_D => i_D(i),
              o_Q => o_Q(i));
  end generate G_NBit_dff2;
  
end mixed;