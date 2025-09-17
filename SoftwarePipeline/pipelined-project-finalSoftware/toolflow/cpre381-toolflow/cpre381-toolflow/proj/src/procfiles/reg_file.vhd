-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- reg_file.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is a MIPS register file
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity reg_file is
generic(N : integer := 32);
  port(i_CLK        : in std_logic;     -- Clock input
       i_RST        : in std_logic;     -- Reset input
       i_WE         : in std_logic;     -- Write enable input
       i_Rd          : in std_logic_vector(N-1 downto 0);     -- Data value input
       s_Rs, s_Rd, s_Rt : in std_logic_vector(4 downto 0); --register selectors
       o_Rs, o_Rt          : out std_logic_vector(N-1 downto 0));   -- Data value output

end reg_file;

architecture mixed of reg_file is

--Registers
component nreg_N is
generic(N : integer := 32);
  port(i_CLK        : in std_logic;     -- Clock input
       i_RST        : in std_logic;     -- Reset input
       i_WEn         : in std_logic;     -- Write enable input
       i_D          : in std_logic_vector(N-1 downto 0);     -- Data value input
       o_Q          : out std_logic_vector(N-1 downto 0));   -- Data value output
end component;

component reg_PC is
  generic(N : integer := 32);
    port(i_CLK        : in std_logic;     -- Clock input
         i_RST        : in std_logic;     -- Reset input
         i_WEn         : in std_logic;     -- Write enable input
         i_D          : in std_logic_vector(N-1 downto 0);     -- Data value input
         o_Q          : out std_logic_vector(N-1 downto 0));   -- Data value output
  
  end component;

--Decoders
component Five_Decoder is
generic(N : integer := 5;  --input
        O : integer := 32); --output
  port(i_S   : in std_logic_vector(N-1 downto 0);
      o_O     : out std_logic_vector(O-1 downto 0);
      i_En : in std_logic);  
end component;

--32 Muxes
component Mux32 is
  port(i_S   : in std_logic_vector(4 downto 0);
      i_DMux: in thirtytwo_array;
      MX_Out : out std_logic_vector(31 downto 0));  
end component;


--define extra signals for register and Muxes
signal s_Mux_Out : thirtytwo_array;

--decoder write enable
signal s_Dec_We : std_logic_vector(31 downto 0);

begin

  --instatniate decoder
  decoder : Five_Decoder
  port map(
    i_S => s_Rd,
    i_En => i_WE,
    o_O => s_Dec_We
  );

  --Rs Mux32 instatiation
  Rs_Mux : Mux32
  port map(
    i_S => s_Rs,
    i_DMux => s_Mux_Out,
    MX_Out => o_Rs
  );

    --Rs Mux32 instantiation
  Rt_Mux : Mux32
  port map(
    i_S => s_Rt,
    i_DMux => s_Mux_Out,
    MX_Out => o_Rt
  );

  --instantiate zero register (reset is always enabled)
  zero_reg : nreg_N
  port map(
          i_CLK => i_CLK, --clock
          i_RST => '1', --Reset
          i_WEn => s_Dec_We(0), --write enable from decoder
          i_D => i_Rd,    --data input from reg file input
          o_Q => s_Mux_Out(0));    --output to mux

    -- Instantiate N-2 reg_N instances.
  G_32Reg: for i in 1 to N-1 generate
    regs: nreg_N port map(
              i_CLK => i_CLK, --clock
              i_RST => i_RST, --Reset
              i_WEn => s_Dec_We(i), --write enable from decoder
              i_D => i_Rd,    --data input from reg file input
              o_Q => s_Mux_Out(i));    -- output to mux
  end generate G_32Reg;


end mixed;
