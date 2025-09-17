------------------------------------
-- Author: Tyler Bibus
-- DESCRIPTION: 16 to 32 bit Extender, signed and unsigned
------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity extender is
generic (
    input : integer := 16;
    output : integer := 32
);
port (
    sign_extend : in std_logic; -- control switch
    ext_input : in std_logic_vector(input-1 downto 0);
    ext_output : out std_logic_vector(output-1 downto 0));
end extender;

architecture behavior of extender is

begin
    ext_output <= x"0000" & ext_input when sign_extend = '0' else 
                  (15 downto 0 => ext_input(15)) & ext_input when sign_extend = '1' else
                  x"00000000";
end behavior;