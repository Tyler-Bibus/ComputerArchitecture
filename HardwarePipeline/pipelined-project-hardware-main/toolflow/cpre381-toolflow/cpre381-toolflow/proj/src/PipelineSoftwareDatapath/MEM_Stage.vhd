-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- MEM_Stage.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This is an MEM Stage module for our top level processor
--
--
-------------------------------------------------------------------------

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;
use work.MIPS_types.all;

entity MEM_Stage is
  port(i_CLK        : in  std_logic;                            -- Clock input
       i_RST        : in  std_logic;                            -- Reset input                        

       -- Instruction and data inputs
       i_instruction_data : in std_logic_vector(31 downto 0);
       i_ALU              : in std_logic_vector(31 downto 0); 
       i_DMemOut          : in std_logic_vector(31 downto 0); 

       -- Individual control signal inputs
       i_LdExtend      : in std_logic;
       i_MemtoReg      : in std_logic_vector(1 downto 0);
    
       -- Data outputs
       o_Rd_data          : out std_logic_vector(31 downto 0));
end MEM_Stage;

architecture structure of MEM_Stage is



    -- Load Halfword MUX --
    component mux_2_16bit is
        port(i_S   : in std_logic_vector(0 downto 0);
        i_DMux: in sixteen_bit_two_array;
        MX_Out : out std_logic_vector(15 downto 0));   
    end component;

    -- Halfword MUX Output Extender --
    component extender is
        generic (
            input : integer := 16;
            output : integer := 32
        );
        port (
            sign_extend : in std_logic; -- control switch
            ext_input   : in std_logic_vector(input - 1 downto 0);
            ext_output  : out std_logic_vector(output - 1 downto 0));
    end component;

    -- Load Byte MUX --
    component mux_4_8bit is
        port(i_S   : in std_logic_vector(1 downto 0);
            i_DMux: in eight_bit_four_array;
            MX_Out : out std_logic_vector(7 downto 0));  
        end component;

    -- Byte MUX Output Extender --
    component extender_8bit is
        generic (
            input : integer := 8;
            output : integer := 32
        );
        port (
            sign_extend : in std_logic; -- control switch
            ext_input   : in std_logic_vector(input-1 downto 0);
            ext_output  : out std_logic_vector(output-1 downto 0));
    end component;

    -- Rd Data Select MUX -- 
    component mux_4 is
        port(i_S   : in std_logic_vector(1 downto 0);
            i_DMux : in half_array;
            MX_Out : out std_logic_vector(31 downto 0));  
    end component;

    -- SIGNALS --
    signal s_DMEM_bytes        : eight_bit_four_array;           -- DMEM Output Array for Bytes
    signal s_DMEM_halfs        : sixteen_bit_two_array;          -- DMEM Output Array for Halfwords
    signal s_Byte_MUX_out      : std_logic_vector(7 downto 0);   -- Byte MUX Output
    signal s_Half_MUX_out      : std_logic_vector(15 downto 0);  -- Halfword MUX Output
    signal s_Byte_extended_out : std_logic_vector(31 downto 0);   -- Byte Extended Output
    signal s_Half_extended_out : std_logic_vector(31 downto 0);  -- Halfword Extended Output
    signal s_RdData_MUX_in     : half_array;                     -- Rd Data MUX Input Array

begin


    -- Populate Byte and Halfword Arrays --
    s_DMEM_bytes(0) <= i_DMemOut(7 downto 0);      -- Byte 0
    s_DMEM_bytes(1) <= i_DMemOut(15 downto 8);     -- Byte 1
    s_DMEM_bytes(2) <= i_DMemOut(23 downto 16);    -- Byte 2
    s_DMEM_bytes(3) <= i_DMemOut(31 downto 24);    -- Byte 3

    s_DMEM_halfs(0) <= i_DMemOut(15 downto 0);     -- Halfword 0
    s_DMEM_halfs(1) <= i_DMemOut(31 downto 16);    -- Halfword 1

    -- Load Byte MUX --
    byteMux : mux_4_8bit
    port map(
        i_S    => i_ALU(1 downto 0),
        i_DMux => s_DMEM_bytes,
        MX_Out => s_Byte_MUX_out
    );

    -- Extend Byte MUX Output --
    byteExt : extender_8bit
    port map(
        sign_extend => i_LdExtend, 
        ext_input   => s_Byte_MUX_out,
        ext_output  => s_Byte_extended_out
    );

    -- Load Halfword MUX --
    halfMux : mux_2_16bit
    port map(
        i_S  => i_ALU(1 downto 1),
        i_DMux => s_DMEM_halfs,
        MX_Out => s_Half_MUX_out
    );

    -- Extend Halfword MUX Output --
    halfExt : extender
    port map(
        sign_extend => i_LdExtend, 
        ext_input   => s_Half_MUX_out,
        ext_output  => s_Half_extended_out
    );

    -- Populate Rd Data MUX Arrays --
    s_RdData_MUX_in(0) <= i_ALU;                -- ALU Output
    s_RdData_MUX_in(1) <= i_DMemOut;           -- DMem Full Output
    s_RdData_MUX_in(2) <= s_Half_extended_out;  -- DMem Halfword Output
    s_RdData_MUX_in(3) <= s_Byte_extended_out;  -- DMem Byte Output

    -- Rd Data Select MUX --
    RdDataMUX : mux_4
    port map(
        i_S  => i_MemtoReg, 
        i_DMux => s_RdData_MUX_in, 
        MX_Out => o_Rd_data
    );

    
end structure;