-------------------------------------------------------------------------
-- Travis Jakl
-- Department of Electrical and Computer Engineering
-- Iowa State University
-------------------------------------------------------------------------


-- MIPS_Processor.vhd
-------------------------------------------------------------------------
-- DESCRIPTION: This file contains a skeleton of a MIPS_Processor  
-- implementation.
-- 
-------------------------------------------------------------------------


library IEEE;
use IEEE.std_logic_1164.all;

library work;
use work.MIPS_types.all;

entity MIPS_Processor is
  generic(N : integer := DATA_WIDTH);
  port(iCLK            : in std_logic;
       iRST            : in std_logic;
       iInstLd         : in std_logic;
       iInstAddr       : in std_logic_vector(N-1 downto 0);  
       iInstExt        : in std_logic_vector(N-1 downto 0);
       oALUOut         : out std_logic_vector(N-1 downto 0)); -- TODO: Hook this up to the output of the ALU. It is important for synthesis that you have this output that can effectively be impacted by all other components so they are not optimized away.

end  MIPS_Processor;


architecture structure of MIPS_Processor is

  -- Required data memory signals
  signal s_DMemWr       : std_logic; -- TODO: use this signal as the final active high data memory write enable signal
  signal s_DMemAddr     : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the final data memory address input
  signal s_DMemData     : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the final data memory data input
  signal s_DMemOut      : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the data memory output
 
  -- Required register file signals 
  signal s_RegWr        : std_logic; -- TODO: use this signal as the final active high write enable input to the register file
  signal s_RegWrAddr    : std_logic_vector(4 downto 0); -- TODO: use this signal as the final destination register address input
  signal s_RegWrData    : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the final data memory data input

  -- Required instruction memory signals
  signal s_IMemAddr     : std_logic_vector(N-1 downto 0); -- Do not assign this signal, assign to s_NextInstAddr instead
  signal s_NextInstAddr : std_logic_vector(N-1 downto 0); -- TODO: use this signal as your intended final instruction memory address input.
  signal s_Inst         : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the instruction signal 

  -- Required halt signal -- for simulation
  signal s_Halt         : std_logic;  -- TODO: this signal indicates to the simulation that intended program execution has completed. (Opcode: 01 0100)

  -- Required overflow signal -- for overflow exception detection
  signal s_Ovfl         : std_logic;  -- TODO: this signal indicates an overflow exception would have been initiated


  -- MIGHT NEED TO REMOVE THIS SINCE OUR MEMORIES OUR WITHIN OUR OTHER MODULES --
  component mem is
    generic(ADDR_WIDTH : integer;
            DATA_WIDTH : integer);
    port(
          clk          : in std_logic;
          addr         : in std_logic_vector((ADDR_WIDTH-1) downto 0);
          data         : in std_logic_vector((DATA_WIDTH-1) downto 0);
          we           : in std_logic := '1';
          q            : out std_logic_vector((DATA_WIDTH -1) downto 0));
  end component;

  -- TODO: You may add any additional signals or components your implementation requires below this comment
 
  component IF_Stage is
    port(i_CLK                : in  std_logic;                         -- Clock input
         i_RST                : in  std_logic;                         -- Reset input 
         i_PC_we              : in  std_logic;                         -- Control for PC Write Enable                       
         i_branch_jump_ctl    : in  std_logic;                         -- Control signal for branch or jump
         i_branch_jump_addr   : in  std_logic_vector(31 downto 0);     -- Address for branch or jump
         o_next_pc            : out std_logic_vector(31 downto 0);     -- Next PC output
         o_pc_plus4           : out std_logic_vector(31 downto 0));    -- PC+4 output  
  end component;

  -- IF Stage to IF/ID Reg Signals --
  signal IF_pc_plus4     :  std_logic_vector(31 downto 0);    -- PC+4    

  component IF_ID is
    port(i_CLK        : in  std_logic;                         -- Clock input
         i_RST        : in  std_logic;                         -- Reset input
         i_WE         : in  std_logic;                         -- Write enable input
         i_pc_plus4   : in  std_logic_vector(31 downto 0);     -- PC+4 input
         i_idata      : in  std_logic_vector(31 downto 0);     -- Instruction Memory data input 
         o_idata      : out std_logic_vector(31 downto 0);      -- Full Instruction output
         o_pc_plus4   : out std_logic_vector(31 downto 0));     -- PC+4 output   
  end component;

  -- IF/ID Reg to ID Stage Signals --
  signal ID_idata        :  std_logic_vector(31 downto 0);    -- Full Instruction (feeds through)
  signal ID_pc_plus4     :  std_logic_vector(31 downto 0);    -- PC+4    (feeds through)

  component ID_Stage is
    port(i_CLK        : in  std_logic;                            -- Clock input
         i_RST        : in  std_logic;                            -- Reset input                        
         i_idata      : in std_logic_vector(31 downto 0);         -- Full Instruction Input
         i_pc_plus4   : in std_logic_vector(31 downto 0);         -- PC+4 Input   
         i_insert_nop : in  std_logic;                            -- sends nop to IDEX for stall
         -- Writeback Inputs
         i_WB_RegWrite   : in  std_logic;                         -- Reg Write Sigal from WB
         i_WB_Rd_data    : in std_logic_vector(31 downto 0);      -- Reg Data from WB
         i_WB_Rd_addr    : in std_logic_vector(4 downto 0);       -- Reg Address from WB
         -- Instruction and data outputs
         o_immediate_data   : out  std_logic_vector(31 downto 0);  -- Extended Immediate Output 
         o_rt_data          : out  std_logic_vector(31 downto 0);  -- Rt Data Output
         o_rs_data          : out  std_logic_vector(31 downto 0);  -- Rs Data Output
         o_rd_addr          : out  std_logic_vector(4 downto 0);   -- Rs Data Output
         o_branch_addr      : out  std_logic_vector(31 downto 0);  -- Branch Address Output
         o_jump_addr        : out  std_logic_vector(31 downto 0);  -- Jump Address Output
         -- Individual control signal outputs
         o_ALUOp         : out  std_logic_vector(5 downto 0);      -- 
         o_BranchCtl     : out  std_logic;                         -- 
         o_MemRead       : out  std_logic;                         -- 
         o_MemWrite      : out  std_logic;                         -- 
         o_ALUSrc        : out  std_logic;                         -- 
         o_RegWrite      : out  std_logic;                         -- 
         o_Jump          : out  std_logic;                         -- 
         o_BranchNE      : out  std_logic;                         -- 
         o_jal_ctl       : out  std_logic;                         -- 
         o_jr_ctl        : out  std_logic;                         -- 
         o_LdExtend      : out  std_logic;                         -- 
         o_Halt          : out  std_logic;                         -- 
         o_MemtoReg      : out  std_logic_vector(1 downto 0));     -- 
  end component;

  -- ID Stage to ID/EX Reg Signals --
  signal ID_immediate_data   : std_logic_vector(31 downto 0); 
  signal ID_rt_data          : std_logic_vector(31 downto 0);
  signal ID_rs_data          : std_logic_vector(31 downto 0);
  signal ID_rd_addr          : std_logic_vector(4 downto 0);
  signal ID_branch_addr      : std_logic_vector(31 downto 0);
  signal ID_jump_addr        : std_logic_vector(31 downto 0);
  signal ID_ALUOp            : std_logic_vector(5 downto 0);    
  signal ID_BranchCtl        : std_logic;                       
  signal ID_MemRead          : std_logic;                       
  signal ID_MemWrite         : std_logic;                       
  signal ID_ALUSrc           : std_logic;                       
  signal ID_RegWrite         : std_logic;                       
  signal ID_Jump             : std_logic;                       
  signal ID_BranchNE         : std_logic;                       
  signal ID_jal_ctl          : std_logic;                       
  signal ID_jr_ctl           : std_logic;                       
  signal ID_LdExtend         : std_logic;                       
  signal ID_Halt             : std_logic;                       
  signal ID_MemtoReg         : std_logic_vector(1 downto 0);   


  component ID_EX is
    port(i_CLK            : in  std_logic;
         i_RST            : in  std_logic;
         i_WE             : in  std_logic;
         -- Instruction and data inputs
         i_instruction_data : in  std_logic_vector(31 downto 0);
         i_immediate_data   : in  std_logic_vector(31 downto 0);
         i_rt_data          : in  std_logic_vector(31 downto 0);
         i_rs_data          : in  std_logic_vector(31 downto 0);
         i_rd_addr          : in  std_logic_vector(4 downto 0);
         i_branch_address   : in  std_logic_vector(31 downto 0);
         i_jump_address     : in  std_logic_vector(31 downto 0);
         i_pc_plus4         : in  std_logic_vector(31 downto 0);  
         -- Individual control signal inputs
         i_ALUOp         : in  std_logic_vector(5 downto 0);
         i_BranchCtl     : in  std_logic;
         i_MemRead       : in  std_logic;
         i_MemWrite      : in  std_logic;
         i_ALUSrc        : in  std_logic;
         i_RegWrite      : in  std_logic;
         i_Jump          : in  std_logic;
         i_BranchNE      : in  std_logic;
         i_jal_ctl       : in  std_logic;
         i_jr_ctl        : in  std_logic;
         i_LdExtend      : in  std_logic;
         i_Halt          : in  std_logic;
         i_MemtoReg      : in  std_logic_vector(1 downto 0);
         -- Outputs
         o_instruction_data : out std_logic_vector(31 downto 0);
         o_rs_data          : out std_logic_vector(31 downto 0);
         o_rt_data          : out std_logic_vector(31 downto 0);
         o_rd_addr          : out  std_logic_vector(4 downto 0);  
         o_immediate        : out std_logic_vector(31 downto 0);
         o_branch_address   : out std_logic_vector(31 downto 0);
         o_jump_address     : out std_logic_vector(31 downto 0);
         o_pc_plus4         : out std_logic_vector(31 downto 0);  
         -- Registered control signals
         o_ALUOp         : out std_logic_vector(5 downto 0);
         o_BranchCtl     : out std_logic;
         o_MemRead       : out std_logic;
         o_MemWrite      : out std_logic;
         o_ALUSrc        : out std_logic;
         o_RegWrite      : out std_logic;
         o_Jump          : out std_logic;
         o_BranchNE      : out std_logic;
         o_jal_ctl       : out std_logic;
         o_jr_ctl        : out std_logic;
         o_LdExtend      : out std_logic;
         o_Halt          : out std_logic;
         o_MemtoReg      : out std_logic_vector(1 downto 0));
  end component;

  -- ID/EX Reg to EX Stage Signals --
  signal EX_instruction_data : std_logic_vector(31 downto 0);
  signal EX_pc_plus4         : std_logic_vector(31 downto 0);
  signal EX_rs_data          : std_logic_vector(31 downto 0);
  signal EX_rt_data          : std_logic_vector(31 downto 0);
  signal EX_rd_addr          : std_logic_vector(4 downto 0);
  signal EX_immediate        : std_logic_vector(31 downto 0);
  signal EX_branch_address   : std_logic_vector(31 downto 0);
  signal EX_jump_address     : std_logic_vector(31 downto 0);
  signal EX_ALUOp            : std_logic_vector(5 downto 0);
  signal EX_BranchCtl        : std_logic;
  signal EX_MemRead          : std_logic;
  signal EX_MemWrite         : std_logic;
  signal EX_ALUSrc           : std_logic;
  signal EX_RegWrite         : std_logic;
  signal EX_Jump             : std_logic;
  signal EX_BranchNE         : std_logic;
  signal EX_jal_ctl          : std_logic;
  signal EX_jr_ctl           : std_logic;
  signal EX_LdExtend         : std_logic;
  signal EX_Halt             : std_logic;
  signal EX_MemtoReg         : std_logic_vector(1 downto 0);

  component EX_Stage is
    port(i_CLK        : in  std_logic;                            -- Clock input
         i_RST        : in  std_logic;                            -- Reset input                        
         -- Instruction and data inputs
         i_instruction_data : in  std_logic_vector(31 downto 0);  -- Full Instruction Input
         i_immediate_data   : in  std_logic_vector(31 downto 0);  -- Extended Immediate Input 
         i_rt_data          : in  std_logic_vector(31 downto 0);  -- Rt Data Input
         i_rs_data          : in  std_logic_vector(31 downto 0);  -- Rs Data Input
         -- Individual control signal outputs
         i_ALUOp         : in  std_logic_vector(5 downto 0);       
         i_BranchCtl     : in  std_logic;                                                  
         i_ALUSrc        : in  std_logic;                                                
         i_BranchNE      : in  std_logic;                             
         -- Data outputs
         o_ALUSrc_out       : out  std_logic_vector(31 downto 0);
         o_ALU              : out  std_logic_vector(31 downto 0); 
         o_Overflow         : out  std_logic;
         -- Individual control signal outputs
         o_Branch        : out  std_logic);
  end component;

  -- EX Stage to EX/MEM Reg Signals --
  signal EX_ALUSrc_out   : std_logic_vector(31 downto 0);
  signal EX_ALU          : std_logic_vector(31 downto 0); 
  signal EX_Overflow     : std_logic;
  signal EX_Branch       : std_logic;

  component EX_MEM is
    port(i_CLK            : in  std_logic;
         i_RST            : in  std_logic;
         i_WE             : in  std_logic;
         -- Instruction and data inputs
         i_instruction_data : in  std_logic_vector(31 downto 0);
         i_ALUSrc           : in  std_logic_vector(31 downto 0);
         i_ALU              : in  std_logic_vector(31 downto 0); 
         i_Overflow         : in  std_logic;
         i_rd_addr          : in  std_logic_vector(4 downto 0);
         i_branch_address   : in  std_logic_vector(31 downto 0);
         i_jump_address     : in  std_logic_vector(31 downto 0);
         i_pc_plus4         : in  std_logic_vector(31 downto 0);  
         -- Individual control signal inputs
         i_Branch        : in  std_logic;
         i_MemRead       : in  std_logic;
         i_MemWrite      : in  std_logic;
         i_RegWrite      : in  std_logic;
         i_Jump          : in  std_logic;
         i_jal_ctl       : in  std_logic;
         i_jr_ctl        : in  std_logic;
         i_LdExtend      : in  std_logic;
         i_Halt          : in  std_logic;
         i_MemtoReg      : in  std_logic_vector(1 downto 0);
         -- Outputs
         o_instruction_data : out std_logic_vector(31 downto 0);
         o_ALUSrc           : out std_logic_vector(31 downto 0);
         o_ALU              : out std_logic_vector(31 downto 0); 
         o_Overflow         : out std_logic;
         o_rd_addr          : out  std_logic_vector(4 downto 0);  
         o_branch_address   : out std_logic_vector(31 downto 0);
         o_jump_address     : out std_logic_vector(31 downto 0);
         o_pc_plus4         : out std_logic_vector(31 downto 0);  
         -- Registered control signals
         o_Branch        : out std_logic;
         o_MemRead       : out std_logic;
         o_MemWrite      : out std_logic;
         o_RegWrite      : out std_logic;
         o_Jump          : out std_logic;
         o_jal_ctl       : out std_logic;
         o_jr_ctl        : out std_logic;
         o_LdExtend      : out std_logic;
         o_Halt          : out std_logic;
         o_MemtoReg      : out std_logic_vector(1 downto 0));
  end component;

  -- EX/MEM Reg Pass Through Signals --
  signal MEM_pc_plus4         : std_logic_vector(31 downto 0);
  signal MEM_Branch           : std_logic;
  signal MEM_RegWrite         : std_logic;
  signal MEM_Jump             : std_logic;
  signal MEM_jal_ctl          : std_logic;
  signal MEM_jr_ctl           : std_logic;
  signal MEM_Halt             : std_logic;
  signal MEM_rd_addr          : std_logic_vector(4 downto 0);
  signal MEM_branch_address   : std_logic_vector(31 downto 0);
  signal MEM_jump_address     : std_logic_vector(31 downto 0);
  signal MEM_Overflow         : std_logic;
  signal MEM_ALU_data         : std_logic_vector(31 downto 0); -- Also to MEM Stage
  signal MEM_instruction_data : std_logic_vector(31 downto 0); -- Also to MEM Stage

  -- EX/MEM Reg to MEM Stage Signals --
  signal MEM_ALUSrc        : std_logic_vector(31 downto 0);
  signal MEM_MemWrite      : std_logic;
  signal MEM_LdExtend      : std_logic;
  signal MEM_MemtoReg      : std_logic_vector(1 downto 0);

  component MEM_Stage is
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
  end component;

  -- MEM Stage to MEM/WB Reg Signal --
  signal MEM_Rd_data          : std_logic_vector(31 downto 0);

  component MEM_WB is
    port(i_CLK            : in  std_logic;
         i_RST            : in  std_logic;
         i_WE             : in  std_logic;
         -- Instruction and Data Inputs
         i_instruction_data : in std_logic_vector(31 downto 0);
         i_Rd_data          : in std_logic_vector(31 downto 0);
         i_ALU_data         : in std_logic_vector(31 downto 0);
         i_rd_addr          : in  std_logic_vector(4 downto 0);
         i_branch_address   : in std_logic_vector(31 downto 0);
         i_jump_address     : in std_logic_vector(31 downto 0);
         i_pc_plus4         : in std_logic_vector(31 downto 0);  
         -- Individual control signal Inputs
         i_Branch        : in std_logic;
         i_RegWrite      : in std_logic;
         i_Jump          : in std_logic;
         i_jal_ctl       : in std_logic;
         i_jr_ctl        : in std_logic;
         i_Halt          : in std_logic;
         i_Overflow      : in std_logic;
         -- Instruction and Data outputs
         o_instruction_data : out std_logic_vector(31 downto 0);
         o_Rd_data          : out std_logic_vector(31 downto 0);
         o_ALU_data         : out std_logic_vector(31 downto 0);
         o_rd_addr          : out  std_logic_vector(4 downto 0);  
         o_branch_address   : out std_logic_vector(31 downto 0);
         o_jump_address     : out std_logic_vector(31 downto 0);
         o_pc_plus4         : out std_logic_vector(31 downto 0);  
         -- Individual control signal outputs
         o_Branch        : out std_logic;
         o_RegWrite      : out std_logic;
         o_Jump          : out std_logic;
         o_jal_ctl       : out std_logic;
         o_jr_ctl        : out std_logic;
         o_Overflow      : out std_logic;
         o_Halt          : out std_logic);
  end component;

  -- MEM/WB Reg Pass Through Signals --
  signal WB_RegWrite  : std_logic;
  signal WB_Halt      : std_logic;

  -- MEM/WB Reg to WB Stage Signals --
  signal WB_Rd_data_init     : std_logic_vector(31 downto 0);
  signal WB_Rd_addr_init     : std_logic_vector(4 downto 0);
  signal WB_pc_plus4         : std_logic_vector(31 downto 0);
  signal WB_ALU_data         : std_logic_vector(31 downto 0);
  signal WB_branch_address   : std_logic_vector(31 downto 0);
  signal WB_jump_address     : std_logic_vector(31 downto 0);
  signal WB_Branch           : std_logic;
  signal WB_Jump             : std_logic;
  signal WB_jal_ctl          : std_logic;
  signal WB_jr_ctl           : std_logic;

  component WB_Stage is
    port(i_CLK        : in  std_logic;         -- Clock input
         i_RST        : in  std_logic;         -- Reset input                        
         -- Instruction and Data Inputs
         i_rd_addr          : in  std_logic_vector(4 downto 0);
         i_rd_data          : in std_logic_vector(31 downto 0);
         i_PCplus4          : in std_logic_vector(31 downto 0);
         i_ALU_data         : in std_logic_vector(31 downto 0);
         i_branch_address   : in std_logic_vector(31 downto 0);
         i_jump_address     : in std_logic_vector(31 downto 0);
         -- Individual control signal Inputs
         i_Branch        : in std_logic;
         i_Jump          : in std_logic;
         i_jal_ctl       : in std_logic;
         i_jr_ctl        : in std_logic;
         -- Data outputs
         o_Rd_addr          : out std_logic_vector(4 downto 0);
         o_rd_data          : out std_logic_vector(31 downto 0);
         o_branch_jump_addr : out std_logic_vector(31 downto 0);
         -- Individual control signal outputs
         o_branch_jump_ctl    : out  std_logic);
  end component;

  -- WB Stage to Processor Signals --
  signal WB_Rd_addr          : std_logic_vector(4 downto 0);
  signal WB_Rd_data          : std_logic_vector(31 downto 0);
  signal WB_branch_jump_addr : std_logic_vector(31 downto 0);
  signal WB_branch_jump_ctl  : std_logic;


  component hazard_detection_unit is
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
  end component;


  -- Hazard Detection Unit Signals --
  signal s_IFID_stall : std_logic;  -- Controls WE for IFID reg
  signal s_PC_stall   : std_logic;  -- Controls PC Stalling

  --signal s_IFID_flush : std_logic;   -- Controls flushing for IFID reg
  --signal s_IDEX_flush : std_logic;   -- Controls flushing for IDEX reg
  --signal s_EXMEM_flush : std_logic;  -- Controls flushing for EXMEM reg
  --signal s_MEMWB_flush : std_logic;  -- Controls flushing for MEMWB reg
  signal s_flush_all   : std_logic;  -- flushes all in case of branch or jump (except MEM/WB)
  signal s_flush_pipe  : std_logic;  -- Flush all or with iRST (actually used)

  signal s_insert_nop  : std_logic; -- Inserts NOP into IDEX (from mux feeding in)



begin




  IMem: mem
    generic map(ADDR_WIDTH => ADDR_WIDTH,
                DATA_WIDTH => N)
    port map(clk  => iCLK,
             addr => s_IMemAddr(11 downto 2),
             data => iInstExt,
             we   => iInstLd,
             q    => s_Inst);
  
  DMem: mem
    generic map(ADDR_WIDTH => ADDR_WIDTH,
                DATA_WIDTH => N)
    port map(clk  => iCLK,
             addr => s_DMemAddr(11 downto 2),
             data => s_DMemData,
             we   => s_DMemWr,
             q    => s_DMemOut);

  -- TODO: Ensure that s_Halt is connected to an output control signal produced from decoding the Halt instruction (Opcode: 01 0100)
  -- TODO: Ensure that s_Ovfl is connected to the overflow output of your ALU

  -- TODO: Implement the rest of your processor below this comment! 


    -- TODO: This is required to be your final input to your instruction memory. This provides a feasible method to externally load the memory module which means that the synthesis tool must assume it knows nothing about the values stored in the instruction memory. If this is not included, much, if not all of the design is optimized out because the synthesis tool will believe the memory to be all zeros.
  with iInstLd select
  s_IMemAddr <= s_NextInstAddr when '0',
    iInstAddr when others;


  -- HAZARD DETECTION UNIT WIREING
  Hazard_Detect : hazard_detection_unit
    port map(
      i_IF_Rs           => ID_idata(25 downto 21),        -- Rs from IF/ID register instruction (consuming d hazard)
      i_IF_Rt           => ID_idata(20 downto 16),        -- Rt from IF/ID Register instruction (consuming d hazard)
      i_EX_Rd           => EX_rd_addr,                    -- Rd from ID/EX Register (producing d hazard)
      i_MEM_Rd          => MEM_rd_addr,                   -- Rd form EX/MEM Register (producing d hazard)
      i_Branch_jump     => WB_branch_jump_ctl,            -- Branch/Jump control from WB stage (flush all regs...)
      o_IF_stall        => s_IFID_stall,                  -- Controls if we are stalling IF/ID
      o_insert_nop      => s_insert_nop,                 -- controls if we are stalling ID/EX
      o_PC_stall        => s_PC_stall,                    -- Controls if we are stalling the pc (NOTE INVERTED!)
      o_flush_all       => s_flush_all              -- Flushes all pipeline registers if we branch or jump
    );

  -- Or the s_flush_all and iRST (used by toolflow we need to allow toolflow to flush regs)
  s_flush_pipe <= s_flush_all or iRST;

  Pipeline_IF_Stage : IF_Stage 
    port map(
         i_CLK                =>  iCLK,                  -- Clock input
         i_RST                =>  iRST,                  -- Reset input     
         i_PC_we              =>  s_PC_stall,            -- controls pc Write Enable       
         i_branch_jump_ctl    =>  WB_branch_jump_ctl,    -- Control signal for branch or jump
         i_branch_jump_addr   =>  WB_branch_jump_addr,   -- Address for branch or jump
         o_next_pc            =>  s_NextInstAddr,
         o_pc_plus4           =>  IF_pc_plus4            -- PC+4 output  
    );  
    

  

  Pipeline_IF_ID : IF_ID 
    port map(
         i_CLK        =>     iCLK,          -- Clock input
         i_RST        =>     s_flush_pipe,          -- Reset input
         i_WE         =>     s_IFID_stall,           -- Write enable input
         i_pc_plus4   =>     IF_pc_plus4,   -- PC+4 input
         i_idata      =>     s_Inst,      -- Instruction Memory data input 
         o_idata      =>     ID_idata,      -- Full Instruction output
         o_pc_plus4   =>     ID_pc_plus4    -- PC+4 output   
    );     
  

  Pipeline_ID_Stage : ID_Stage 
    port map(
         i_CLK        =>   iCLK,             -- Clock input
         i_RST        =>   iRST,             -- Reset input                        
         i_idata      =>   ID_idata,         -- Full Instruction Input
         i_pc_plus4   =>   ID_pc_plus4,      -- PC+4 Input   
         i_insert_nop =>   s_insert_nop,     -- Stall, Feed nop to ID/EX
         -- Writeback Inputs
         i_WB_RegWrite   =>   WB_RegWrite,   -- Reg Write Sigal from WB
         i_WB_Rd_data    =>   WB_Rd_data,    -- Reg Data from WB
         i_WB_Rd_addr    =>   WB_Rd_addr,    -- Reg Address from WB
         -- Instruction and data outputs
         o_immediate_data   =>  ID_immediate_data, -- Extended Immediate Output 
         o_rt_data          =>  ID_rt_data,        -- Rt Data Output
         o_rs_data          =>  ID_rs_data,        -- Rs Data Output
         o_rd_addr          =>  ID_rd_addr,        -- Rd Address Output
         o_branch_addr      =>  ID_branch_addr,    -- Branch Address Output
         o_jump_addr        =>  ID_jump_addr,      -- Jump Address Output
         -- Individual control signal outputs
         o_ALUOp         =>     ID_ALUOp,
         o_BranchCtl     =>     ID_BranchCtl,
         o_MemRead       =>     ID_MemRead,
         o_MemWrite      =>     ID_MemWrite,
         o_ALUSrc        =>     ID_ALUSrc,
         o_RegWrite      =>     ID_RegWrite,
         o_Jump          =>     ID_Jump,
         o_BranchNE      =>     ID_BranchNE,
         o_jal_ctl       =>     ID_jal_ctl,
         o_jr_ctl        =>     ID_jr_ctl,
         o_LdExtend      =>     ID_LdExtend,
         o_Halt          =>     ID_Halt,
         o_MemtoReg      =>     ID_MemtoReg
    );    

  -- Processor's Register Write Signals --
  s_RegWr     <= WB_RegWrite;
  s_RegWrAddr <= WB_Rd_addr;
  s_RegWrData <= WB_Rd_data;


  Pipeline_ID_EX : ID_EX 
    port map(
         i_CLK            =>  iCLK,
         i_RST            =>  s_flush_pipe,
         i_WE             =>  '1',
         -- Instruction and data inputs
         i_instruction_data => ID_idata,
         i_immediate_data   => ID_immediate_data,
         i_rt_data          => ID_rt_data,     
         i_rs_data          => ID_rs_data,   
         i_rd_addr          => ID_rd_addr,
         i_branch_address   => ID_branch_addr, 
         i_jump_address     => ID_jump_addr,   
         i_pc_plus4         => ID_pc_plus4,
         -- Individual control signal inputs
         i_ALUOp         => ID_ALUOp,    
         i_BranchCtl     => ID_BranchCtl,
         i_MemRead       => ID_MemRead,  
         i_MemWrite      => ID_MemWrite, 
         i_ALUSrc        => ID_ALUSrc,   
         i_RegWrite      => ID_RegWrite, 
         i_Jump          => ID_Jump,     
         i_BranchNE      => ID_BranchNE, 
         i_jal_ctl       => ID_jal_ctl,  
         i_jr_ctl        => ID_jr_ctl,   
         i_LdExtend      => ID_LdExtend, 
         i_Halt          => ID_Halt,     
         i_MemtoReg      => ID_MemtoReg, 
         -- Outputs
         o_instruction_data => EX_instruction_data,
         o_rs_data          => EX_rs_data,         
         o_rt_data          => EX_rt_data,        
         o_rd_addr          => EX_rd_addr,
         o_immediate        => EX_immediate,      
         o_branch_address   => EX_branch_address,  
         o_jump_address     => EX_jump_address,   
         o_pc_plus4         => EX_pc_plus4,
         -- Registered control signals
         o_ALUOp         => EX_ALUOp,    
         o_BranchCtl     => EX_BranchCtl,
         o_MemRead       => EX_MemRead,  
         o_MemWrite      => EX_MemWrite, 
         o_ALUSrc        => EX_ALUSrc,   
         o_RegWrite      => EX_RegWrite, 
         o_Jump          => EX_Jump,     
         o_BranchNE      => EX_BranchNE, 
         o_jal_ctl       => EX_jal_ctl,  
         o_jr_ctl        => EX_jr_ctl,   
         o_LdExtend      => EX_LdExtend, 
         o_Halt          => EX_Halt,     
         o_MemtoReg      => EX_MemtoReg 
    );

  Pipeline_EX_Stage : EX_Stage 
    port map(
         i_CLK        =>      iCLK,    -- Clock input
         i_RST        =>      iRST,    -- Reset input                        
         -- Instruction and data inputs
         i_instruction_data => EX_instruction_data,
         i_immediate_data   => EX_immediate,
         i_rt_data          => EX_rt_data,
         i_rs_data          => EX_rs_data,
         -- Individual control signal outputs
         i_ALUOp         =>   EX_ALUOp,
         i_BranchCtl     =>   EX_BranchCtl,
         i_ALUSrc        =>   EX_ALUSrc,                      
         i_BranchNE      =>   EX_BranchNE,
         -- Data outputs
         o_ALUSrc_out       => EX_ALUSrc_out,
         o_ALU              => EX_ALU,
         o_Overflow         => EX_Overflow,
         -- Individual control signal outputs
         o_Branch        => EX_Branch
    );

  -- Send ALU Output to Processor Output Port --
  oALUOut <= EX_ALU;

  Pipeline_EX_MEM : EX_MEM 
    port map(
         i_CLK            =>  iCLK,
         i_RST            =>  s_flush_pipe,
         i_WE             =>  '1',
         -- Instruction and data inputs
         i_instruction_data => EX_instruction_data,
         i_ALUSrc           => EX_ALUSrc_out,
         i_ALU              => EX_ALU,
         i_Overflow         => EX_Overflow,
         i_rd_addr          => EX_rd_addr,
         i_branch_address   => EX_branch_address,
         i_jump_address     => EX_jump_address,  
         i_pc_plus4         => EX_pc_plus4,
         -- Individual control signal inputs
         i_Branch        => EX_Branch,
         i_MemRead       => EX_MemRead, 
         i_MemWrite      => EX_MemWrite,
         i_RegWrite      => EX_RegWrite,
         i_Jump          => EX_Jump,    
         i_jal_ctl       => EX_jal_ctl,  
         i_jr_ctl        => EX_jr_ctl,  
         i_LdExtend      => EX_LdExtend, 
         i_Halt          => EX_Halt,     
         i_MemtoReg      => EX_MemtoReg, 
         -- Outputs
         o_instruction_data => MEM_instruction_data,
         o_ALUSrc           => MEM_ALUSrc,
         o_ALU              => MEM_ALU_data,
         o_Overflow         => MEM_Overflow,
         o_rd_addr          => MEM_rd_addr,
         o_branch_address   => MEM_branch_address,
         o_jump_address     => MEM_jump_address,
         o_pc_plus4         => MEM_pc_plus4,
         -- Registered control signals
         o_Branch        => MEM_Branch,
         o_MemRead       => open,   ------------- DOUBLE CHECK IF THIS SIGNAL IS NEEDED SOMEWHERE
         o_MemWrite      => MEM_MemWrite,
         o_RegWrite      => MEM_RegWrite,
         o_Jump          => MEM_Jump,   
         o_jal_ctl       => MEM_jal_ctl,
         o_jr_ctl        => MEM_jr_ctl, 
         o_LdExtend      => MEM_LdExtend,
         o_Halt          => MEM_Halt,
         o_MemtoReg      => MEM_MemtoReg
    );

    -- Wire EX/MEM Reg Signals to DMEM --
    s_DMemWr   <= MEM_MemWrite;
    s_DMemData <= MEM_ALUSrc;
    s_DMemAddr <= MEM_ALU_data;

  Pipeline_MEM_Stage : MEM_Stage 
    port map(
         i_CLK        =>  iCLK, -- Clock input
         i_RST        =>  iRST, -- Reset input                        
         -- Instruction and data inputs
         i_instruction_data => MEM_instruction_data,
         i_ALU              => MEM_ALU_data,
         i_DMemOut          => s_DMemOut,
         -- Individual control signal inputs
         i_LdExtend      => MEM_LdExtend,
         i_MemtoReg      => MEM_MemtoReg,
         -- Data outputs
         o_Rd_data       => MEM_Rd_data
    );

  Pipeline_MEM_WB : MEM_WB 
    port map(
         i_CLK            =>  iCLK,
         i_RST            =>  iRST,
         i_WE             =>  '1',
         -- Instruction and Data Inputs
         i_instruction_data => MEM_instruction_data,
         i_Rd_data          => MEM_Rd_data,
         i_ALU_data         => MEM_ALU_data,
         i_rd_addr          => MEM_rd_addr,
         i_branch_address   => MEM_branch_address,
         i_jump_address     => MEM_jump_address,
         i_pc_plus4         => MEM_pc_plus4,
         -- Individual control signal Inputs
         i_Branch        => MEM_Branch,  
         i_RegWrite      => MEM_RegWrite,
         i_Jump          => MEM_Jump,   
         i_jal_ctl       => MEM_jal_ctl, 
         i_jr_ctl        => MEM_jr_ctl,  
         i_Halt          => MEM_Halt,
         i_Overflow      => MEM_Overflow,    
         -- Instruction and Data outputs
         o_instruction_data => open,
         o_Rd_data          => WB_Rd_data_init,
         o_ALU_data         => WB_ALU_data,       
         o_rd_addr          => WB_Rd_addr_init,
         o_branch_address   => WB_branch_address, 
         o_jump_address     => WB_jump_address,   
         o_pc_plus4         => WB_pc_plus4,
         -- Individual control signal outputs
         o_Branch        => WB_Branch,
         o_RegWrite      => WB_RegWrite,
         o_Jump          => WB_Jump,   
         o_jal_ctl       => WB_jal_ctl,
         o_jr_ctl        => WB_jr_ctl, 
         o_Overflow      => s_Ovfl,
         o_Halt          => WB_Halt
    );

  Pipeline_WB_Stage : WB_Stage 
    port map(
         i_CLK        =>   iCLK,   -- Clock input
         i_RST        =>   iRST,   -- Reset input                        
         -- Instruction and Data Inputs
         i_rd_addr          => WB_Rd_addr_init,
         i_rd_data          => WB_Rd_data_init,
         i_PCplus4          => WB_pc_plus4,
         i_ALU_data         => WB_ALU_data,
         i_branch_address   => WB_branch_address,
         i_jump_address     => WB_jump_address,
         -- Individual control signal Inputs
         i_Branch        => WB_Branch,
         i_Jump          => WB_Jump,
         i_jal_ctl       => WB_jal_ctl,
         i_jr_ctl        => WB_jr_ctl, 
         -- Data outputs
         o_Rd_addr          => WB_Rd_addr,
         o_rd_data          => WB_Rd_data,
         o_branch_jump_addr => WB_branch_jump_addr,
         -- Individual control signal outputs
         o_branch_jump_ctl  => WB_branch_jump_ctl
    );

    s_Halt <= WB_Halt;



--   -- Required data memory signals
--   s_DMemWr       : std_logic; -- TODO: use this signal as the final active high data memory write enable signal
--   s_DMemAddr     : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the final data memory address input
--   s_DMemData     : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the final data memory data input
--   s_DMemOut      : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the data memory output
 
--   -- Required register file signals 
--   s_RegWr        : std_logic; -- TODO: use this signal as the final active high write enable input to the register file
--   s_RegWrAddr    : std_logic_vector(4 downto 0); -- TODO: use this signal as the final destination register address input
--   s_RegWrData    : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the final data memory data input

--   -- Required instruction memory signals
--   s_IMemAddr     : std_logic_vector(N-1 downto 0); -- Do not assign this signal, assign to s_NextInstAddr instead
--   s_NextInstAddr : std_logic_vector(N-1 downto 0); -- TODO: use this signal as your intended final instruction memory address input.
--   s_Inst         : std_logic_vector(N-1 downto 0); -- TODO: use this signal as the instruction signal 

--   -- Required halt signal -- for simulation
--   s_Halt         : std_logic;  -- TODO: this signal indicates to the simulation that intended program execution has completed. (Opcode: 01 0100)

--   -- Required overflow signal -- for overflow exception detection
--   s_Ovfl         : std_logic;  -- TODO: this signal indicates an overflow exception would have been initiated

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

-- -----------------------------------------------------------------------------------------------



end structure;
