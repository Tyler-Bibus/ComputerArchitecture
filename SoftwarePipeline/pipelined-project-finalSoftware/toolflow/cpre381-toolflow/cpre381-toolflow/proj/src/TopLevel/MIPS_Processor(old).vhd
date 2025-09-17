-------------------------------------------------------------------------
-- Henry Duwe
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- MIPS_Processor.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a skeleton of a MIPS_Processor  
-- implementation.

-- 01/29/2019 by H3::Design created.
-------------------------------------------------------------------------


-- library IEEE;
-- use IEEE.std_logic_1164.all;

-- library work;
-- use work.MIPS_types.all;

-- entity MIPS_Processor_old is
--   generic(N : integer := DATA_WIDTH);
--   port(iCLK            : in std_logic;
--        iRST            : in std_logic;
--        iInstLd         : in std_logic;
--        iInstAddr       : in std_logic_vector(N-1 downto 0);
--        iInstExt        : in std_logic_vector(N-1 downto 0);
--        oALUOut         : out std_logic_vector(N-1 downto 0)); --  Hook this up to the output of the ALU. It is important for synthesis that you have this output that can effectively be impacted by all other components so they are not optimized away.

-- end  MIPS_Processor_old;


-- architecture structure of MIPS_Processor_old is

--   -- Required data memory signals
--   signal s_DMemWr       : std_logic; --  use this signal as the final active high data memory write enable signal
--   signal s_DMemAddr     : std_logic_vector(N-1 downto 0); --  use this signal as the final data memory address input
--   signal s_DMemData     : std_logic_vector(N-1 downto 0); --  use this signal as the final data memory data input
--   signal s_DMemOut      : std_logic_vector(N-1 downto 0); --  use this signal as the data memory output
 
--   -- Required register file signals 
--   signal s_RegWr        : std_logic; -- use this signal as the final active high write enable input to the register file
--   signal s_RegWrAddr    : std_logic_vector(4 downto 0); --  use this signal as the final destination register address input
--   signal s_RegWrData    : std_logic_vector(N-1 downto 0); --  use this signal as the final data memory data input

--   -- Required instruction memory signals
--   signal s_IMemAddr     : std_logic_vector(N-1 downto 0); -- Do not assign this signal, assign to s_NextInstAddr instead
--   signal s_NextInstAddr : std_logic_vector(N-1 downto 0); --  use this signal as your intended final instruction memory address input.
--   signal s_Inst         : std_logic_vector(N-1 downto 0); --  use this signal as the instruction signal 

--   -- Required halt signal -- for simulation
--   signal s_Halt         : std_logic;  -- this signal indicates to the simulation that intended program execution has completed. (Opcode: 01 0100)

--   -- Required overflow signal -- for overflow exception detection
--   signal s_Ovfl         : std_logic;  -- TODO: this signal indicates an overflow exception would have been initiated

--   component mem is
--     generic(ADDR_WIDTH : integer;
--             DATA_WIDTH : integer);
--     port(
--           clk          : in std_logic;
--           addr         : in std_logic_vector((ADDR_WIDTH-1) downto 0);
--           data         : in std_logic_vector((DATA_WIDTH-1) downto 0);
--           we           : in std_logic := '1';
--           q            : out std_logic_vector((DATA_WIDTH -1) downto 0));
--     end component;

--   -- TODO: You may add any additional signals or components your implementation 
--   --       requires below this comment

--     -- Define Mixed (all sub components) --
--     component fetch is
--         port (
--             i_PC : in std_logic_vector(31 downto 0); -- The last PC address
--             i_init_jump_address : in std_logic_vector(25 downto 0); -- The jump address (instruction [25 - 0])
--             i_control_jr   : in std_logic; -- Jump address chooser (inst or alu)
--             i_alu_out      : in std_logic_vector(31 downto 0);
--             i_control_jump : in std_logic; -- Jump control from control unit
--             i_control_branch : in std_logic; -- Branch control from control unit
--             i_control_branchne : in std_logic; --Branch not equal control
--             i_alu_zero : in std_logic; -- Zero flag from ALU
--             i_32_immediate : in std_logic_vector(31 downto 0); -- Instruction [15-0] after sign extension to 32 bits
--             o_pc_plus4   : out std_logic_vector(31 downto 0); -- pc plus 4 for JAL
--             o_next_PC : out std_logic_vector(31 downto 0) -- final fetch output (next PC address)
--         );
--     end component;

--     component control_unit is
--         port (
--             i_inst : in std_logic_vector(5 downto 0); -- Instruction from Instruction Mem
--             i_funct         : in std_logic_vector(5 downto 0);         -- function code for jr
--             o_ALUOp : out std_logic_vector(5 downto 0); -- ALU Operation TO BE DETERMINED DEPENDING ON HOW THE ALU CONTROL IS COMPRISED
--             o_RegDst : out std_logic; -- Signal for rd write
--             o_Branch : out std_logic; -- Signal for Branch
--             o_MemRead : out std_logic; -- Signal to read from Memory
--             o_MemToReg          : out std_logic_vector(1 downto 0);                       -- Signal to send Memory data to reg file
--             o_MemWrite : out std_logic; -- Signal to write to Memory
--             o_ALUSrc : out std_logic; -- Signal for ALUSrc (0-Reg vs 1-Immediate)
--             o_RegWrite : out std_logic; -- Signal to write to reg
--             o_SignExt           : out std_logic;                       -- signal to sign extend
--             o_Jump              : out std_logic;                       -- signal for jump ctl
--             o_BranchNE          : out std_logic;                       -- signal for branching when not equal
--             o_jal_ctl           : out std_logic;                       -- Control for JAL
--             o_jr_ctl            : out std_logic;                       -- control for jump address select (J or JR)
--             o_LdExtend          : out std_logic;                       -- Control for LB and LH for their sign extenders
--             o_Halt              : out std_logic -- Signal halt
--         );
--     end component;

--     component alu_control_unit is
--         port (
--             i_funct : in std_logic_vector(5 downto 0); -- Funct from IMem
--             i_ALUOp : in std_logic_vector(5 downto 0); -- From Main Control Logic: usage => just opcode if instr uses ALU
--             o_Sel : out std_logic_vector(4 downto 0); -- Signal to select output (See Green Card for selection)
--             o_ShiftDir : out std_logic; -- Signal for shift direction (0 == left, 1 == Right)
--             o_OverflowEn : out std_logic; -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
--             o_ShiftArith : out std_logic; -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
--             o_AddSub : out std_logic); -- Signal for Add/Sub (0 == Add, 1 == Sub)
--     end component;

--     component alu is
--         port (
--             i_input1 : in std_logic_vector(31 downto 0); -- Input 1 32 bit input
--             i_input2 : in std_logic_vector(31 downto 0); -- Input 2 32 bit input
--             i_shiftAmt : in std_logic_vector(4 downto 0); -- Shift amount 5 bit input (SHAMT Bits)
--             i_sel : in std_logic_vector(4 downto 0); -- Select 5 bit input (ALU Control Bits)
--             i_addSub : in std_logic; -- Add/Subtract control bit
--             i_shiftDir : in std_logic; -- Shift direction control bit
--             i_shiftArith : in std_logic; -- Shift arithmetic control bit
--             o_zero : out std_logic; -- Zero flag output
--             o_overflow : out std_logic; 
--             o_output : out std_logic_vector(31 downto 0) -- Output 32 bit output
--         );
--     end component;

--     -- 2:1 32 bit mux
--     component mux2t1_N is
--         generic (N : integer := 32); -- Generic of type integer for input/output data width. Default value is 32.
--         port (
--             i_S : in std_logic;
--             i_D0 : in std_logic_vector(N - 1 downto 0);
--             i_D1 : in std_logic_vector(N - 1 downto 0);
--             o_O : out std_logic_vector(N - 1 downto 0));
--     end component;

--     -- 2:1 5 bit mux
--     component mux2t1_5 is
--         generic (N : integer := 5);
--         port (
--             i_S : in std_logic;
--             i_D0 : in std_logic_vector(N - 1 downto 0);
--             i_D1 : in std_logic_vector(N - 1 downto 0);
--             o_O : out std_logic_vector(N - 1 downto 0));
--     end component;

--     -- 32 bit register (PC)
--     component reg_N is
--         generic (N : integer := 32);
--         port (
--             i_CLK : in std_logic; -- Clock input
--             i_RST : in std_logic; -- Reset input
--             i_WEn : in std_logic; -- Write enable input
--             i_D : in std_logic_vector(N - 1 downto 0); -- Data value input
--             o_Q : out std_logic_vector(N - 1 downto 0)); -- Data value output
--     end component;

--     component reg_PC is
--         generic(N : integer := 32);
--           port(i_CLK        : in std_logic;     -- Clock input
--                i_RST        : in std_logic;     -- Reset input
--                i_WEn         : in std_logic;     -- Write enable input
--                i_D          : in std_logic_vector(N-1 downto 0);     -- Data value input
--                o_Q          : out std_logic_vector(N-1 downto 0));   -- Data value output
--     end component;

--     -- register file
--     component reg_file is
--         generic (N : integer := 32);
--         port (
--             i_CLK : in std_logic; -- Clock input
--             i_RST : in std_logic; -- Reset input
--             i_WE : in std_logic; -- Write enable input
--             i_Rd : in std_logic_vector(N - 1 downto 0); -- Data value input
--             s_Rs, s_Rd, s_Rt : in std_logic_vector(4 downto 0); --register selectors
--             o_Rs, o_Rt : out std_logic_vector(N - 1 downto 0)); -- Data value output
--     end component;

--     -- sign extender 16 to 32 bit
--     component extender is
--         generic (
--             input : integer := 16;
--             output : integer := 32
--         );
--         port (
--             sign_extend : in std_logic; -- control switch
--             ext_input : in std_logic_vector(input - 1 downto 0);
--             ext_output : out std_logic_vector(output - 1 downto 0));
--     end component;

--     -- MUXES FOR THE LB LH LBU LHB
--     component mux_2_16bit is
--         port(i_S   : in std_logic_vector(0 downto 0);
--         i_DMux: in sixteen_bit_two_array;
--         MX_Out : out std_logic_vector(15 downto 0));   
--       end component;

--     component mux_4_8bit is
--     port(i_S   : in std_logic_vector(1 downto 0);
--         i_DMux: in eight_bit_four_array;
--         MX_Out : out std_logic_vector(7 downto 0));  
--     end component;

--     component mux_4 is
--         port(i_S   : in std_logic_vector(1 downto 0);
--             i_DMux: in half_array;
--             MX_Out : out std_logic_vector(31 downto 0));  
--     end component;

--     -- BYTE EXTENDER

--     component extender_8bit is
--         generic (
--             input : integer := 8;
--             output : integer := 32
--         );
--         port (
--             sign_extend : in std_logic; -- control switch
--             ext_input : in std_logic_vector(input-1 downto 0);
--             ext_output : out std_logic_vector(output-1 downto 0));
--     end component;


--     component rippleadder                                               -------- ADDING RIPPLE ADDER 
--         generic (N : integer := 32);                                    -------- FOR PC+4 
--         port (
--             i_C : in std_logic;
--             i_X : in std_logic_vector(N - 1 downto 0);
--             i_Y : in std_logic_vector(N - 1 downto 0);
--             o_S : out std_logic_vector(N - 1 downto 0);
--             o_C : out std_logic);
--     end component;

--     component barrel_shifter is                                         --------- Adding Barrel Shifter  
--         port (                                                          --------- For jump address calculation
--             i_sh_amt : in std_logic_vector(4 downto 0);
--             i_sh_dir : in std_logic;
--             i_sh_arith : in std_logic;
--             i_data_in : in std_logic_vector(31 downto 0);
--             o_data_out : out std_logic_vector(31 downto 0));
--     end component;


--     ---------------------------------
--     -- DEFINE ALL INTERNAL SIGNALS --
--     ---------------------------------

--     -- PC Signals --
--     signal internal_PC : std_logic_vector(31 downto 0); -- Program Counter
--     signal IF_PCplus4  : std_logic_vector(31 downto 0); -- IF Pipeline Register PC + 4
--     signal ID_PCplus4  : std_logic_vector(31 downto 0); -- ID Pipeline Register PC + 4
--     signal internal_next_PC : std_logic_vector(31 downto 0); -- Next Program Counter
--     signal internal_PCplus4 : std_logic_vector(31 downto 0); --PC +4 for jal

--     -- Instruction --
--     signal internal_inst : std_logic_vector(31 downto 0); -- Instruction
--     signal IF_instruction : std_logic_vector(31 downto 0); -- IF Pipeline Stage Instruction
--     signal ID_instruction : std_logic_vector(31 downto 0); -- ID Pipeline Stage Instruction

--     -- Control Signals --
--     signal internal_jump_ctrl : std_logic; -- Jump Control
--     signal internal_branch_ctrl : std_logic; -- Branch Control
--     signal internal_mem_read : std_logic; -- Memory Read
--     signal internal_mem_to_reg : std_logic_vector(1 downto 0); -- Memory to Register
--     signal internal_sign_ext_ctl : std_logic; -- if we sign extend immediate
--     signal internal_branch_ne : std_logic; -- Branch not equal
--     signal internal_jal_ctl : std_logic; -- Jump and link select
--     signal internal_load_ext : std_logic;
--     signal internal_jr_ctl: std_logic;  -- jump address select 

--     -- Jump Signals --
--     signal ID_jump_addr : std_logic_vector(31 downto 0); -- ID Pipeline Stage Jump Address
--     signal EX_jump_addr : std_logic_vector(31 downto 0); -- EX Pipeline Stage Jump Address

--     -- Branch Signals --
--     signal ID_branch_addr : std_logic_vector(31 downto 0); -- ID Pipeline Stage Branch Address
--     signal EX_branch_addr : std_logic_vector(31 downto 0); -- EX Pipeline Stage Branch Address


--     --signal s_DMemWr : std_logic; -- Memory Write
--     signal internal_alu_src : std_logic; -- ALU Source
--     signal internal_reg_write : std_logic; -- Register Write
--     signal internal_alu_op : std_logic_vector(5 downto 0); -- ALU Operation

--     -- ALU Control signals --

--     signal internal_alu_sel : std_logic_vector(4 downto 0);
--     signal internal_alu_addsub : std_logic;
--     signal internal_alu_shiftDir : std_logic;
--     signal internal_alu_shiftArith : std_logic;
--     signal internal_alu_overflowEn : std_logic;

--     -- ALU Signals --
--     signal internal_zero_flag : std_logic; -- Zero Flag
--     signal internal_alu_output : std_logic_vector(31 downto 0); -- ALU Output
--     signal internal_alu_input2 : std_logic_vector(31 downto 0); -- ALU Input 2 from mux
--     signal internal_overflow : std_logic;

--     -- Register signals --
--     signal internal_rs_value : std_logic_vector(31 downto 0); -- Register Source Value
--     signal internal_rt_value : std_logic_vector(31 downto 0); -- Register Target Value
--     signal internal_rd_value : std_logic_vector(31 downto 0); -- Register Destination Value
--     signal internal_rs : std_logic_vector(4 downto 0); -- Register Source
--     signal internal_rt : std_logic_vector(4 downto 0); -- Register Target
--     signal internal_rd : std_logic_vector(4 downto 0); -- Register Destination
--     signal internal_first_rd_mux_out : std_logic_vector(4 downto 0); -- first Rd mux output
--     signal internal_reg_dest : std_logic;

--     -- Immediate Signals -- 
--     signal ID_sign_extended_imm : std_logic_vector(31 downto 0); -- Sign Extended Immediate in ID stage
--     signal EX_sign_extended_imm : std_logic_vector(31 downto 0); -- Sign Extended Immediate in EX stage

--     -- Other dataflow signals --
--     --signal internal_sign_extended_imm : std_logic_vector(31 downto 0); -- Sign Extended Immediate        -- replaeced with pipeline stages immediates
--     signal internal_alu_dmem_writeback : std_logic_vector(31 downto 0); -- first write back mux
--     signal internal_dmem_read : std_logic_vector(31 downto 0); -- Data Memory Read
--     signal internal_dmem_bytes : eight_bit_four_array;
--     signal internal_dmem_halfs : sixteen_bit_two_array;
--     signal internal_dmem_byte : std_logic_vector(7 downto 0);
--     signal internal_dmem_byte_extended : std_logic_vector(31 downto 0);
--     signal internal_dmem_half : std_logic_vector(15 downto 0);
--     signal internal_dmem_half_extended : std_logic_vector(31 downto 0);
--     signal internal_writeback1_inputs : half_array;
--     signal ID_shifted_imm : std_logic_vector(31 downto 0); -- Shifted immediate in ID stage

-- begin

-- -----------------------------------------------------------------------------------------------
--   -- WIRE ALL MIPS WITH MY OWN SIGNALS                                                       --
--   s_RegWr <= internal_reg_write;                                                             --
--   s_RegWrAddr <= internal_rd;                                                                --
--   s_RegWrData <= internal_rd_value;                                                          --
--   s_DMemAddr <= internal_alu_output;                                                         --
--   s_DMemData <= internal_rt_value;                                                           --
--   s_NextInstAddr <= internal_next_PC;                                                        --
--   s_Inst <= internal_inst;                                                                   --
--   s_Ovfl <= (internal_overflow and internal_alu_overflowEn);                                 --
--   oALUOut <= internal_alu_output;                                                            --
--   internal_rs <= ID_instruction(25 downto 21);                                               --
--   internal_rt <= ID_instruction(20 downto 16);                                               --
-- -----------------------------------------------------------------------------------------------


--   -- TODO: This is required to be your final input to your instruction memory. This provides a feasible method to 
--   -- externally load the memory module which means that the synthesis tool must assume it knows nothing about the 
--   -- values stored in the instruction memory. If this is not included, much, if not all of the design is optimized 
--   -- out because the synthesis tool will believe the memory to be all zeros.
  
--   with iInstLd select
--     s_IMemAddr <= s_NextInstAddr when '0',
--       iInstAddr when others;


--   IMem: mem
--     generic map(ADDR_WIDTH => ADDR_WIDTH,
--                 DATA_WIDTH => N)
--     port map(clk  => iCLK,
--              addr => internal_PC(11 downto 2),
--              data => iInstExt,
--              we   => iInstLd,
--              q    => internal_inst);




--   DMem: mem
--     generic map(ADDR_WIDTH => ADDR_WIDTH,
--                 DATA_WIDTH => N)
--     port map(clk  => iCLK,
--              addr => s_DMemAddr(11 downto 2),
--              data => s_DMemData,
--              we   => s_DMemWr,
--              q    => s_DMemOut);

--     internal_dmem_read <= s_DMemOut;

--       -- PC Register
--       pcReg: reg_PC
--       port map (
--           i_CLK => iCLK, -- Clock input
--           i_RST => iRST, -- Reset input
--           i_WEn => '1', -- Write enable input
--           i_D => internal_next_PC, -- Data value input
--           o_Q => internal_PC -- Data value output
--       );

  

--       -- 2:1 5bit First Rd Mux
--       firstWriteMux : mux2t1_5
--       port map (
--           i_S => internal_reg_dest,
--           i_D0 => ID_instruction(20 downto 16),
--           i_D1 => ID_instruction(15 downto 11),
--           o_O => internal_first_rd_mux_out
--       );

--       -- 2:1 5bit Second Rd Mux (JAL)
--       secondWriteMux : mux2t1_5
--       port map (
--           i_S => internal_jal_ctl,
--           i_D0 => internal_first_rd_mux_out,
--           i_D1 => "11111",
--           o_O => internal_rd
--       );
  
--       -- Reg file
--       registerFile : reg_file
--       port map (
--           i_CLK => iCLK, -- Clock input
--           i_RST => iRST, -- Reset input
--           i_WE => internal_reg_write, -- Write enable input
--           i_Rd => internal_rd_value, -- Data value input
--           s_Rs => internal_rs, --register selectors
--           s_Rd => internal_rd, --register selectors
--           s_Rt => internal_rt, --register selectors
--           o_Rs => internal_rs_value, 
--           o_Rt => internal_rt_value -- Data value output
--       );
  
--       -- Control
--       controlUnit : control_unit
--       port map (
--           i_inst     => ID_instruction(31 downto 26), -- Instruction from Instruction Mem
--           i_funct    => ID_instruction(5 downto 0), --funct from instruciton
--           o_ALUOp    => internal_alu_op, -- ALU Operation TO BE DETERMINED DEPENDING ON HOW THE ALU CONTROL IS COMPRISED
--           o_RegDst   => internal_reg_dest, -- Signal for rd write
--           o_Branch   => internal_branch_ctrl, -- Signal for Branch
--           o_MemRead  => internal_mem_read, -- Signal to read from Memory
--           o_MemToReg => internal_mem_to_reg, -- Signal to send Memory data to reg file
--           o_MemWrite => s_DMemWr, -- Signal to write to Memory
--           o_ALUSrc   => internal_alu_src, -- Signal for ALUSrc (0-Reg vs 1-Immediate)
--           o_RegWrite => internal_reg_write, -- Signal to write to reg
--           o_Jump     => internal_jump_ctrl,
--           o_BranchNE => internal_branch_ne,
--           o_jal_ctl  => internal_jal_ctl,
--           o_jr_ctl   => internal_jr_ctl,
--           o_SignExt  => internal_sign_ext_ctl,                      -- signal to sign extend
--           o_LdExtend => internal_load_ext,
--           o_Halt     => open -- CHANGE ONCE ALL STAGES ARE INPUTTED
--       );
  
--       -- Sign Extender
--       signExtender : extender
--       port map (
--           sign_extend => internal_sign_ext_ctl, 
--           ext_input => ID_instruction(15 downto 0),
--           ext_output => ID_sign_extended_imm
--       );
  
--       -- ALU Control
--       aluControl : alu_control_unit
--       port map (
--           i_funct => internal_inst(5 downto 0), -- Funct from IMem
--           i_ALUOp => internal_alu_op, -- From Main Control Logic: usage => just opcode if instr uses ALU
--           o_Sel => internal_alu_sel, -- Signal to select output (See Green Card for selection)
--           o_ShiftDir => internal_alu_shiftDir, -- Signal for shift direction (0 == left, 1 == Right)
--           o_OverflowEn => internal_alu_overflowEn, -- Determines if the ALU will output an overflow signal or not (THIS & OF => overflow)
--           o_ShiftArith => internal_alu_shiftArith, -- Shift Logical or Arithmatic (0 == logical, 1 == Arithmatic) 
--           o_AddSub => internal_alu_addsub -- Signal for Add/Sub (0 == Add, 1 == Sub)
--       );
  
--       -- 2:1 32bit mux into ALU
--       aluInput2 : mux2t1_N
--       port map (
--           i_S => internal_alu_src,
--           i_D0 => internal_rt_value,
--           i_D1 => ID_sign_extended_imm, -- NOT THE RIGHT STAGE
--                                         -- SIMPLY FOR TESTING SAKE RN
--           o_O => internal_alu_input2
--       );
  
--       -- ALU -- 
--       aluUnit : alu
--       port map (
--           i_input1 => internal_rs_value, -- Input 1 32 bit input
--           i_input2 => internal_alu_input2, -- Input 2 32 bit input
--           i_shiftAmt => internal_inst(10 downto 6), -- Shift amount 5 bit input (SHAMT Bits)
--           i_sel => internal_alu_sel, -- Select 5 bit input (ALU Control Bits)
--           i_addSub => internal_alu_addsub, -- Add/Subtract control bit
--           i_shiftDir => internal_alu_shiftDir, -- Shift direction control bit
--           i_shiftArith => internal_alu_shiftArith, -- Shift arithmetic control bit
--           o_zero => internal_zero_flag, -- Zero flag output
--           o_overflow => internal_overflow,
--           o_output => internal_alu_output -- Output 32 bit output
--       );
  
--     -- Populate byte input array
--     internal_dmem_bytes(0) <= internal_dmem_read(7 downto 0);  -- offset 0
--     internal_dmem_bytes(1) <= internal_dmem_read(15 downto 8);  -- offset 0
--     internal_dmem_bytes(2) <= internal_dmem_read(23 downto 16);  -- offset 0
--     internal_dmem_bytes(3) <= internal_dmem_read(31 downto 24);  -- offset 0


--     -- load byte
--     byteMux : mux_4_8bit
--     port map(
--         i_S  => s_DMemAddr(1 downto 0),
--         i_DMux => internal_dmem_bytes,
--         MX_Out => internal_dmem_byte
--     );

--     -- extend byte
--     byteExt : extender_8bit
--     port map(
--         sign_extend => internal_load_ext, 
--         ext_input => internal_dmem_byte,
--         ext_output => internal_dmem_byte_extended
--     );

--     -- Populate halfword input array
--     internal_dmem_halfs(0) <= internal_dmem_read(15 downto 0); -- offset 0
--     internal_dmem_halfs(1) <= internal_dmem_read(31 downto 16); --offset 1

--     -- load halfword
--     halfMux : mux_2_16bit
--     port map(
--         i_S  => s_DMemAddr(1 downto 1),
--         i_DMux => internal_dmem_halfs,
--         MX_Out => internal_dmem_half
--     );

--     -- extend halfword
--     halfExtender : extender
--     port map(
--         sign_extend => internal_load_ext, 
--         ext_input => internal_dmem_half,
--         ext_output => internal_dmem_half_extended
--     );

--     -- Populate first write back inputs
--     internal_writeback1_inputs(0) <= internal_alu_output;
--     internal_writeback1_inputs(1) <= internal_dmem_read;
--     internal_writeback1_inputs(2) <= internal_dmem_half_extended;
--     internal_writeback1_inputs(3) <= internal_dmem_byte_extended;

--     -- 4:1 32bit mux write back
--     muxFirstWriteBack : mux_4
--     port map(
--         i_S  => internal_mem_to_reg, --TODO EXTEND
--         i_DMux => internal_writeback1_inputs, -- TODO POPULATE
--         MX_Out => internal_alu_dmem_writeback
--     );


--     -- 2:1 32bit final write back (JAL or normal wrback)
--     finalMuxWriteBack : mux2t1_N
--     port map(
--         i_S => internal_jal_ctl,
--         i_D0 => internal_alu_dmem_writeback,
--         i_D1 => internal_PCplus4,
--         o_O => internal_rd_value
--     );



--     -------------------------------------------------------------------------------------------
--     --------------------- SUBJECT TO GETTING RID OF DUE TO OUR PIPELININE ---------------------
--     -------------------------------------------------------------------------------------------
--     -- Fetch Unit
--     fetchUnit : fetch
--     port map (
--         i_PC => internal_PC, -- The last PC address
--         i_init_jump_address => internal_inst(25 downto 0), -- The jump address (instruction [25 - 0])
--         i_control_jr => internal_jr_ctl, -- Jump address chooser (inst or alu)
--         i_alu_out  => internal_alu_output,
--         i_control_jump => internal_jump_ctrl, -- Jump control from control unit
--         i_control_branch => internal_branch_ctrl, -- Branch control from control unit
--         i_control_branchne => internal_branch_ne, --Branch not equal control
--         i_alu_zero => internal_zero_flag, -- Zero flag from ALU
--         i_32_immediate => ID_sign_extended_imm, -- Instruction [15-0] after sign extension to 32 bits
--         o_pc_plus4   => internal_PCplus4,     -- PC plus 4
--         o_next_PC => internal_next_PC -- final fetch output (next PC address)
--     );
--     -------------------------------------------------------------------------------------------
--     -------------------------------------------------------------------------------------------
--     -------------------------------------------------------------------------------------------

--     -- Adder for PC+4
--     plus4 : rippleadder
--     port map(
--     i_C => '0',
--     i_X => internal_PC,
--     i_Y => x"00000004",
--     o_S => IF_PCplus4,
--     o_C => open
--     );

--     -- Shifter for jump and branch
--     barrel_shifter_jump_addr : barrel_shifter port map(
--         i_sh_amt => b"00010",
--         i_sh_dir => '0',
--         i_sh_arith => '0',
--         i_data_in => ID_sign_extended_imm,
--         o_data_out => ID_shifted_imm
--     );

--     ID_jump_addr <= ID_PCplus4(31 downto 28) & ID_shifted_imm(27 downto 0); -- Creating ID stage jump address through concatination


--     -- Adder for PC+4
--     PCplus4plusimm : rippleadder
--     port map(
--     i_C => '0',
--     i_X => ID_PCplus4,
--     i_Y => ID_shifted_imm,
--     o_S => ID_branch_addr,
--     o_C => open
--     );


--     ----------------------------------
--     ------- PIPELINE REGISTERS -------
--     ----------------------------------

--     IF_ID_Register : IF_ID 
--     port map(i_CLK        =>  iCLK,             -- Clock input
--              i_RST        =>  iRST,             -- Reset input
--              i_WE         =>  '1',              -- Write enable input
--              i_pc_plus4   =>  IF_PCplus4,       -- PC+4 input
--              i_idata      =>  IF_instruction,   -- Instruction Memory data input 
--              o_idata      =>  ID_instruction,   -- Full Instruction output
--              o_pc_plus4   =>  ID_PCplus4       -- PC+4 output
--     );    
    


    
    


-- end structure;

