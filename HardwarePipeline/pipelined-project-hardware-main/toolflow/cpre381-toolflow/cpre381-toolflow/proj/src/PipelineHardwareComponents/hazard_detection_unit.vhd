-------------------------------------------------------------------------
-- Tyler Bibus
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- hazard_detection_unit.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is the hazard detection unit. It will order flushes
--  and stalls as needed
-- NOTE ALL STALL SIGNALS ARE INVERTED (1 = do not stall, 0 = stall)
-- THIS IS BECAUSE IT IS DIRECTLY WIRED TO write_enable
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity hazard_detection_unit is
  port(
    i_IF_Rs : in std_logic_vector(4 downto 0);      -- Rs from IF/ID register (consuming d hazard)
    i_IF_Rt : in std_logic_vector(4 downto 0);      -- Rt from IF/ID Register (consuming d hazard)
    i_EX_Rd : in std_logic_vector(4 downto 0);      -- Rd from ID/EX Register (producing d hazard)
    i_MEM_Rd : in std_logic_vector(4 downto 0);     -- Rd form EX/MEM Register (producing d hazard)
    i_Branch_jump : in std_logic;                   -- Branch/Jump control from WB stage (flush all regs...)
    o_IF_stall : out std_logic;                     -- Controls if we are stalling IF/ID
    o_insert_nop : out std_logic;                  -- controls if we are stalling ID/EX
    o_PC_stall  : out std_logic;                    -- Controls if we are stalling the pc
    o_flush_all : out std_logic                     -- Flushes all pipeline registers if we branch or jump
  );                      
  

end hazard_detection_unit;

architecture dataflow of hazard_detection_unit is

  signal s_IF_stall, s_ID_EX_stall : std_logic;

begin



  s_IF_stall <= '0' when (((not (i_IF_Rs = "00000")) and ((i_IF_Rs = i_EX_Rd) or (i_IF_Rs = i_MEM_Rd)))
                    or ((not (i_IF_Rt = "00000")) and ((i_IF_Rt = i_EX_Rd) or (i_IF_Rt = i_MEM_Rd))))
                    else '1';

  o_IF_stall <= s_IF_stall;
  o_PC_stall <= '0' when (s_IF_stall = '0' and i_Branch_jump = '0') else '1';
  o_insert_nop <= '1' when s_IF_stall = '0' else '0';
  o_flush_all <= i_Branch_jump;


end dataflow;