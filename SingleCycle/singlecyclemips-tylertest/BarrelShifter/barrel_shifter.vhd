-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- barrel_shifter.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is a barrel shifter module for our CPU
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
--use work.mux_package.all;

entity barrel_shifter is
  port( i_sh_amt      : in std_logic_vector(4 downto 0);    -- Shift amount
        i_sh_dir      : in std_logic;                       -- Shift Direction (0=left, 1=right)
        i_sh_arith    : in std_logic;                       -- Shift Arithmetic (0=logical, 1=arithmetic)
        i_data_in     : in std_logic_vector(31 downto 0);   -- Data In
        o_data_out    : out std_logic_vector(31 downto 0)); -- Data Out
end barrel_shifter;  

architecture structural of barrel_shifter is




----------------------------------------------------------
-- Gonna have to create a 32to1 MUX using one bit inputs
-- *create this with a single 32 bit input though
--  and a single one bit output (PORT MAP BELOW)
component onebit32t1mux is
    port(i_S                  : in std_logic_vector(4 downto 0);
         i_data_in            : in std_logic_vector(31 downto 0);
         o_data_out           : out std_logic);
  end component;
----------------------------------------------------------


-- Include component 2-1 MUX
component mux2t1 is
    port(i_S                  : in std_logic;
         i_D0                 : in std_logic;
         i_D1                 : in std_logic;
         o_O                  : out std_logic);
  end component;

-- Include component 2-input AND gate
  component andg2 is
  port(i_A          : in std_logic;
       i_B          : in std_logic;
       o_F          : out std_logic);
  end component;



-- Set signal for sign bit
signal s_signbit : std_logic;

-- Set signal for left shift MUX input (reverse of data_in)
signal s_data_in_rev : std_logic_vector(31 downto 0);  -- For inputting into left shift MUX

-- Signals for sign bit MUX path
signal s_sign_shamt_muxout, s_sign_shdir_muxout : std_logic;

signal s_left_mux_out, s_right_mux_out : std_logic_vector(30 downto 0);

signal s_right_pad_bit : std_logic;

signal s_right_pad_full, s_left_pad_full : std_logic_vector(31 downto 0);

type right_mux_in is array(30 downto 0) of std_logic_vector(31 downto 0);
signal s_right_mux_in : right_mux_in;

type shift_left_input is array(30 downto 0) of std_logic_vector(31 downto 0);
signal s_shift_left_input : shift_left_input;


begin

-- Set sign bit signal
s_signbit <= i_data_in(31);


-- Reverse input data for reverse signal
  gen_reverse : for j in 0 to 31 generate
    begin
      s_data_in_rev(j) <= i_data_in(31 - j);
  end generate gen_reverse;


-------------------------
-- Sign bit MUX output --
-------------------------

sign_shamt_mux : onebit32t1mux
  port map(i_S         =>  i_sh_amt,
           i_data_in   =>  s_data_in_rev,
           o_data_out  =>  s_sign_shamt_muxout);

sign_shdir_mux : mux2t1
  port map(i_S      => i_sh_dir,      
           i_D0     => s_sign_shamt_muxout,        
           i_D1     => '0',          
           o_O      => s_sign_shdir_muxout);

sign_sharith_mux : mux2t1
  port map(i_S      => i_sh_arith,      
           i_D0     => s_sign_shdir_muxout,        
           i_D1     => s_signbit,  
           o_O      => o_data_out(31)); -- Output of final MUX is the sign bit or left most bit for logical

---------------------------------------
-- Bits [30:0] MUX Output Generation --
---------------------------------------


  G_right_pad : andg2
  port map(i_A         =>  i_sh_arith,
           i_B         =>  s_signbit,
           o_F         =>  s_right_pad_bit);

  s_right_pad_full <= (others => s_right_pad_bit);
  s_left_pad_full  <= (others => '0');


G_Shift_MUX: for i in 0 to 30 generate


  s_right_mux_in(i) <= s_data_in_rev when (i = 0) else 
                    s_right_pad_full(31 downto (32-i)) & i_data_in(31 downto i);


  shift_right_mux : onebit32t1mux
  port map(i_S         =>  i_sh_amt,
           i_data_in   =>  s_right_mux_in(i),    
           o_data_out  =>  s_right_mux_out(i));

  

  s_shift_left_input(i) <= s_left_pad_full(31 downto (i+1)) & s_data_in_rev(31 downto (31-i));

  shift_left_mux : onebit32t1mux
  port map(i_S         =>  i_sh_amt,
           i_data_in   =>  s_shift_left_input(i), -- Verify signal correctness
           o_data_out  =>  s_left_mux_out(i));


  MUXI: mux2t1 port map(
            i_S      => i_sh_dir,            -- Select the shift direction
            i_D0     => s_left_mux_out(i),   -- Shift left MUX outputs
            i_D1     => s_right_mux_out(i),  -- Shift right MUX outputs
            o_O      => o_data_out(i));      -- Set shift MUX outputs to barrel shifter outputs


end generate G_Shift_MUX;




end structural;
