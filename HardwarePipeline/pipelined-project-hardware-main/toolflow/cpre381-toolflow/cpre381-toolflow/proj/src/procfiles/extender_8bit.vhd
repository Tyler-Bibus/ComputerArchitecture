------------------------------------
-- Author: Tyler Bibus
-- DESCRIPTION: 8 to 32 bit Extender, signed and unsigned
------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity extender_8bit is
generic (
    input : integer := 8;
    output : integer := 32
);
port (
    sign_extend : in std_logic; -- control switch
    ext_input : in std_logic_vector(input-1 downto 0);
    ext_output : out std_logic_vector(output-1 downto 0));
end extender_8bit;

architecture behavior of extender_8bit is

begin
    ext_output <= x"000000" & ext_input when sign_extend = '0' else 
                  (23 downto 0 => ext_input(7)) & ext_input when sign_extend = '1' else
                  x"00000000";
end behavior;