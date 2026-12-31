---------------------------------------------------------------------------------------------
-- Copyright 2025 Hananya Ribo 
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
---------------------------------------------------------------------------------------------
library IEEE;
use ieee.std_logic_1164.all;
USE work.cond_compilation_package.all;


package aux_package is

	component RV32IMscMCU is
	generic(
		MODELSIM          : integer := G_MODELSIM;
		WORD_GRANULARITY  : boolean := G_WORD_GRANULARITY;
		DATA_BUS_WIDTH    : integer := 32;
		ITCM_ADDR_WIDTH   : integer := G_ADDRWIDTH;
		DTCM_ADDR_WIDTH   : integer := G_ADDRWIDTH;
		PC_WIDTH          : integer := G_PC_WIDTH;
		MA_WIDTH          : integer := G_MA_WIDTH;
		DATA_WORDS_NUM    : integer := G_DATA_WORDSNUM;
		CLK_CNT_WIDTH     : integer := 16
	);

	PORT(
		-- Board inputs
		clk_i		: in STD_LOGIC;		-- 50 MHz board clock
		rst_i		: in STD_LOGIC;		-- KEY0 system reset
		SW_i		: in STD_LOGIC_VECTOR(7 downto 0);
		KEY_i           : in STD_LOGIC_VECTOR(3 downto 1);
		CAPIN1_i        : in STD_LOGIC; 
    		CAPIN2_i        : in STD_LOGIC; 
		-- GPIO outputs
		LEDR_o		: out STD_LOGIC_VECTOR(7 downto 0);

		HEX0_o		: out STD_LOGIC_VECTOR(6 downto 0);
		HEX1_o		: out STD_LOGIC_VECTOR(6 downto 0);
		HEX2_o		: out STD_LOGIC_VECTOR(6 downto 0);
		HEX3_o		: out STD_LOGIC_VECTOR(6 downto 0);
		HEX4_o		: out STD_LOGIC_VECTOR(6 downto 0);
		HEX5_o		: out STD_LOGIC_VECTOR(6 downto 0);
		PWM_o           : out STD_LOGIC;
		-- Debug outputs for ModelSim / SignalTap
		pc_o		: out STD_LOGIC_VECTOR(PC_WIDTH-1 downto 0);
		instruction_o	: out STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
		mclk_cnt_o	: out STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 downto 0)
	);

	end component;
----------------------------------------------------------------------------------------
	component RV32IM_CORE IS
	generic( 
			WORD_GRANULARITY 	: boolean 	:= G_WORD_GRANULARITY;
			DATA_BUS_WIDTH 		: integer 	:= 32;
			ITCM_ADDR_WIDTH 	: integer 	:= G_ADDRWIDTH;
			DTCM_ADDR_WIDTH 	: integer 	:= G_ADDRWIDTH;
			PC_WIDTH 		: integer 	:= G_PC_WIDTH;
			MA_WIDTH 		: integer 	:= G_MA_WIDTH;
			DATA_WORDS_NUM 		: integer 	:= G_DATA_WORDSNUM;
			CLK_CNT_WIDTH 		: integer 	:= 16
	);
	PORT(	
		--Inputs from the MCU
		rst_i		 	:in	STD_LOGIC;   -- Active high system reset from the MCU
		clk_i			:in	STD_LOGIC;   -- MCLK from the MCU clock tree
		io_data_rd_i 		:in 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);    -- Data BUS read from the selected memory mapped peripheral
                --Inputs from the divider accelerator
		div_busy_i 		:in 	STD_LOGIC;
		quotient_i 		:in 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		rem_i      		:in 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		--Outputs 
		pc_o			:out	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		instruction_o		:out	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		RegWrite_ctrl_o		:out 	STD_LOGIC;
		Branch_ctrl_o		:out 	STD_LOGIC;
		read_data1_o 		:out	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		read_data2_o 		:out	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		write_data_o		:out	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);     -- Final value written back to the register file 
		alu_res_o 		:out	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);															
		brTaken_o		:out 	STD_LOGIC; 
		dtcm_addr_o		:out 	STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
		dtcm_data_wr_o		:out 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		dtcm_data_rd_o		:out 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		wb_res_o                :out    STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		mclk_cnt_o		:out	STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 DOWNTO 0);
		mul_ctrl_o              :out    STD_LOGIC;
		mul_res_o               :out    STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		-- Divider accelerator interface
		div_ctrl_o 		:out 	STD_LOGIC;
		-- Interrupt interface 
		inta_o			:out 	STD_LOGIC; 
		gie_o			:out 	STD_LOGIC; 
		-- Data Memory BUS
		data_addr_o 		:out 	STD_LOGIC_VECTOR(13 DOWNTO 0); 		         -- Full 14 bit byte address for memory mapped I/O
		data_wr_o 		:out 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);     -- Data written by the CPU to the peripheral
		MemRead_ctrl_o 		:out 	STD_LOGIC;					 -- CPU is performing a Load operation
		MemWrite_ctrl_o		:out 	STD_LOGIC
		
	);		
	end component;
---------------------------------------------------------  
	component control is
  	PORT( 
		--Inputs
		clk_i  			: in STD_LOGIC;
		rst_i  			: in STD_LOGIC;
		intr_i 			: in STD_LOGIC;
		instruction_i 		: in 	STD_LOGIC_VECTOR(31 downto 0);
		DIVbusy_i 		: in 	STD_LOGIC;  -- Indicates that the divider is still working
		--Outputs
		RegDst_ctrl_o 		: out 	STD_LOGIC;
		ALUSrc_ctrl_o 		: out 	STD_LOGIC;
		MemtoReg_ctrl_o 	: out 	STD_LOGIC;
		RegWrite_ctrl_o 	: out 	STD_LOGIC;
		MemRead_ctrl_o 		: out 	STD_LOGIC;
		MemWrite_ctrl_o	 	: out 	STD_LOGIC;
		Branch_ctrl_o 		: out 	STD_LOGIC;
		Jal_ctrl_o 		: out 	STD_LOGIC;
		Jalr_ctrl_o 		: out 	STD_LOGIC;
		Mul_ctrl_o              : out 	STD_LOGIC;
		DIVctrl_o      		: out 	STD_LOGIC;  -- '1' for division/remainder instructions
		PChold_o       		: out 	STD_LOGIC;  -- Holds the PC while division is running
		WBSrc1_ctrl_o 		: out 	STD_LOGIC_VECTOR(1 downto 0);
		WBSrc0_ctrl_o  		: out 	STD_LOGIC;  
		UpperIm_ctrl_o		: out 	STD_LOGIC_VECTOR(1 downto 0);
		inta_o             	: out STD_LOGIC;
		IntCycle1_ctrl_o	: out STD_LOGIC;
		IntCycle2_ctrl_o   	: out STD_LOGIC;
		Reti_ctrl_o        	: out STD_LOGIC;
		ALUOp_ctrl_o	 	: out 	STD_LOGIC_VECTOR(4 downto 0)
	);
	END component;
---------------------------------------------------------	
	component dmemory is
		generic(
			DATA_BUS_WIDTH 	: integer := 32;
			DTCM_ADDR_WIDTH : integer := 8;
			WORDS_NUM 	: integer := 256
		);
		PORT(	
			--Inputs
			clk_i		: IN 	STD_LOGIC;
			rst_i		: IN 	STD_LOGIC;
			dtcm_addr_i 	: IN 	STD_LOGIC_VECTOR(DTCM_ADDR_WIDTH-1 DOWNTO 0);
			dtcm_data_wr_i 	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			MemRead_ctrl_i  : IN 	STD_LOGIC;
			MemWrite_ctrl_i : IN 	STD_LOGIC;
			
			--Outputs
			dtcm_data_rd_o 	: OUT STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------		
	component Execute is
		generic(
			DATA_BUS_WIDTH 	: integer := 32;
			PC_WIDTH 	: integer := 10
		);
		PORT(	
			--Inputs
			read_data1_i 	: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			read_data2_i 	: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			sign_extend_i 	: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
			UpperIm_ctrl_i	: IN 	STD_LOGIC_VECTOR(1 DOWNTO 0);
			ALUOp_ctrl_i	: IN 	STD_LOGIC_VECTOR(4 DOWNTO 0);
			ALUSrc_ctrl_i 	: IN 	STD_LOGIC;
			pc_i						: IN 	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
				
			--Outputs
			brTaken_o 	: OUT	STD_LOGIC;
			alu_res_o 	: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			addr_gen_o 	: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0)
		);
	end component;
---------------------------------------------------------		
	component Idecode is
		generic(
			PC_WIDTH 	: integer	:= 10;
			DATA_BUS_WIDTH	: integer := 32
		);
		PORT(
			--Inputs
			clk_i		: IN 	STD_LOGIC;
			rst_i		: IN 	STD_LOGIC;
			pc_plus4_i	: IN	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
			instruction_i 	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			dtcm_data_rd_i 	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			alu_res_i	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			RegDst_ctrl_i 	: IN 	STD_LOGIC;
			RegWrite_ctrl_i : IN 	STD_LOGIC;
			MemtoReg_ctrl_i : IN 	STD_LOGIC;
			IntCycle1_ctrl_i: IN 	STD_LOGIC; 
			IntCycle2_ctrl_i: IN 	STD_LOGIC; 
			Reti_ctrl_i	: IN 	STD_LOGIC; 
			int_type_data_i	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0); 
			int_ret_addr_i	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0); 
			
			--Outputs
			read_data1_o	: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			read_data2_o	: OUT 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
			gie_o		: OUT 	STD_LOGIC; -- NEW
			int_type_o	: OUT 	STD_LOGIC_VECTOR(7 DOWNTO 0); 
			SignExt_o 	: OUT 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)		 
		);
	end component;
---------------------------------------------------------		
	component Ifetch is
	generic(
		WORD_GRANULARITY 	: boolean	:= False;
		DATA_BUS_WIDTH 		: integer	:= 32;
		PC_WIDTH 		: integer	:= 10;
		ITCM_ADDR_WIDTH 	: integer	:= 8;
		WORDS_NUM 		: integer	:= 256
	);
	PORT(
		--Inputs
		clk_i		: IN 	STD_LOGIC;
		rst_i 		: IN 	STD_LOGIC;
		addr_gen_i 	: IN 	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
    		Branch_ctrl_i	: IN 	STD_LOGIC;
    		brTaken_i 	: IN 	STD_LOGIC;
		Jal_ctrl_i	: IN 	STD_LOGIC;
		Jalr_ctrl_i	: IN 	STD_LOGIC;
		alu_res_i 	: IN 	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0);
		PChold_i 	: IN 	STD_LOGIC;  -- Holds the current PC during division
		int_jump_i	: IN 	STD_LOGIC;  -- jump to ISR during interrupt Cycle 2
		int_target_i	: IN 	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0); -- ISR address read from Mem[TYPE]
		
		--Outputs
		pc_o 		: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		pc_plus4_o 	: OUT	STD_LOGIC_VECTOR(PC_WIDTH-1 DOWNTO 0);
		instruction_o 	: OUT	STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 DOWNTO 0)
	);
	end component;
---------------------------------------------------------
	component PLL is
		port(
			areset		: IN STD_LOGIC  := '0';
			inclk0		: IN STD_LOGIC  := '0';
			c0     		: OUT STD_LOGIC ;
			locked		: OUT STD_LOGIC 
		);
        end component;
---------------------------------------------------------	
        component div_accelerator is
	generic( N : integer := 32
	);
	port(
		--Inputs
		mclk_i		: in 	STD_LOGIC;	-- CPU clock domain
		divclk_i	: in 	STD_LOGIC;	-- fast divider clock domain
		rst_i		: in 	STD_LOGIC;
		DIVctrl_i	: in 	STD_LOGIC;	-- '1' while a div/rem instruction executes
		read_data1_i	: in 	STD_LOGIC_VECTOR(N-1 downto 0);	-- Dividend
		read_data2_i	: in 	STD_LOGIC_VECTOR(N-1 downto 0);	-- Divisor
		--Outputs
		Quotient_o 	: out STD_LOGIC_VECTOR(N-1 downto 0); -- Division quotient
		Rem_o      	: out STD_LOGIC_VECTOR(N-1 downto 0); -- Division remainder
		DIVbusy_o	: out	STD_LOGIC	-- Indicates that the division is still in progress
	);
        end component;
---------------------------------------------------------
       component Sync is
	generic( DATA_WIDTH : integer := 32
	);
	port(
		--Inputs
		clk_i		: in 	STD_LOGIC;	-- destination domain clock (divclk)
		rst_i		: in 	STD_LOGIC;
		read_data1_i	: in 	STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
		read_data2_i	: in 	STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
		--Outputs
		Ain_o		: out	STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
		Bin_o		: out	STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0)
	);
       end component; 
----------------------------------------------------------
       component Divider is
	generic( N : integer := 32
	);
	port(   --Inputs
		divclk_i	: in 	STD_LOGIC;
		divrst_i	: in 	STD_LOGIC;	                -- reset the divider registers
		divena_i	: in 	STD_LOGIC;	                -- enable of the division
		Ain_i		: in 	STD_LOGIC_VECTOR(N-1 downto 0);	-- Dividend 
		Bin_i		: in 	STD_LOGIC_VECTOR(N-1 downto 0);	-- Divisor 
		--Outputs
		quotient_o	: out	STD_LOGIC_VECTOR(N-1 downto 0);  
		residue_o	: out	STD_LOGIC_VECTOR(N-1 downto 0);
		divbusy_o	: out	STD_LOGIC
	);
       end component;  
---------------------------------------------------------- 
	component clock_tree is
	generic(
		MODELSIM : integer := G_MODELSIM
	);
	PORT(
		--Inputs
		baseclk_i	: in 	STD_LOGIC;	-- 50MHz board clock
		areset_i	: in 	STD_LOGIC;

		--Outputs
		mclk_o		: out	STD_LOGIC;	-- CPU clock
		smclk_o		: out	STD_LOGIC;	-- peripherals clock
		divclk_o	: out	STD_LOGIC;	-- division accelerator clock (fast)
		locked_o	: out	STD_LOGIC
	);
	end component;
----------------------------------------------------------
	component GPIO_Output_Reg is
    	generic(
        	WIDTH         : integer := 8;                                   -- number of bits that the GPIO saves 
        	DATA_BUS_WIDTH: integer := 32                                   -- data bus bits
    		);
    	port(
        	wrclk_i      : in  STD_LOGIC;                                   -- clock used to write the GPIO register
        	rst_i        : in  STD_LOGIC;
        	cs_i         : in  STD_LOGIC;                                   -- chip select (address match)
        	MemWrite_i   : in  STD_LOGIC;
        	data_wr_i    : in  STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0); -- the data BUS that comes from the CPU 
        	-- Outputs
        	port_o       : out STD_LOGIC_VECTOR(WIDTH-1 downto 0);          -- stored value sent to the output device
        	data_rd_o    : out STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)  -- stored value returned to the data bus when the cpu wants to read
    		);
	end component;
-----------------------------------------------------------
	component GPIO is
    	generic(
        	DATA_BUS_WIDTH : integer := 32  -- CPU data bus width
    		);
    	port(
        	wrclk_i    : in  STD_LOGIC;
        	rst_i      : in  STD_LOGIC;
        	io_sel_i   : in  STD_LOGIC;     -- '1' when the address is in the I/O region
        	addr_i     : in  STD_LOGIC_VECTOR(13 downto 0);  -- full byte address from the CPU
        	MemWrite_i : in  STD_LOGIC;
        	MemRead_i  : in  STD_LOGIC;
        	-- physical pins
        	SW_i       : in  STD_LOGIC_VECTOR(7 downto 0);   -- SW0 to SW7
        	LEDR_o     : out STD_LOGIC_VECTOR(7 downto 0);   -- LEDR0 to LEDR7
        	HEX0_o     : out STD_LOGIC_VECTOR(6 downto 0);
        	HEX1_o     : out STD_LOGIC_VECTOR(6 downto 0);
        	HEX2_o     : out STD_LOGIC_VECTOR(6 downto 0);
        	HEX3_o     : out STD_LOGIC_VECTOR(6 downto 0);
        	HEX4_o     : out STD_LOGIC_VECTOR(6 downto 0);
        	HEX5_o     : out STD_LOGIC_VECTOR(6 downto 0);
        	-- bus read back
        	gpio_hit_o : out STD_LOGIC;  -- '1' when the current address belongs to a GPIO device
        	data_bus_io: inout STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)  -- Bidirectional Data BUS
    		);
	end component;
--------------------------------------------------------------
	component hex7seg is
    	port(
        	digit_i : in  STD_LOGIC_VECTOR(3 downto 0);
        	seg_o   : out STD_LOGIC_VECTOR(6 downto 0)   -- active low
    		);
	end component;
--------------------------------------------------------------
	component BidirPin is
	generic( width: integer:=16 );
	port(   Dout: 	in 	std_logic_vector(width-1 downto 0);
		en:	in 	std_logic;
		Din:	out	std_logic_vector(width-1 downto 0);
		IOpin: 	inout 	std_logic_vector(width-1 downto 0)
	);
	end component;
---------------------------------------------------------------
	component pushbuttons is
    	generic( DATA_BUS_WIDTH : integer := 32 );
    	port(
        	clk_i        : in  STD_LOGIC;
        	rst_i        : in  STD_LOGIC;
        	key1_i       : in  STD_LOGIC;    -- board pushbuttons active low, already debounced
        	key2_i       : in  STD_LOGIC;
        	key3_i       : in  STD_LOGIC;
        	io_sel_i     : in  STD_LOGIC;
        	addr_i       : in  STD_LOGIC_VECTOR(13 downto 0);
        	MemRead_i    : in  STD_LOGIC;
        	key1_event_o : out STD_LOGIC;  -- interrupt events rising edge on button release
        	key2_event_o : out STD_LOGIC;
        	key3_event_o : out STD_LOGIC;
        	pb_hit_o     : out STD_LOGIC;
        	data_bus_io  : inout STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)  -- Bidirectional Data Bus

    	);
	end component;
---------------------------------------------------------------
	component interrupt_controller is
    	generic(
        	DATA_BUS_WIDTH : integer := 32
    	);
    	port(
        	clk_i       : in  STD_LOGIC;     -- mclk
        	rst_i       : in  STD_LOGIC;
        	-- Memory mapped bus interface
        	io_sel_i    : in  STD_LOGIC;
        	addr_i      : in  STD_LOGIC_VECTOR(13 downto 0);
        	MemWrite_i  : in  STD_LOGIC;
        	MemRead_i   : in  STD_LOGIC;
        	-- Interrupt source events
        	bt_event_i   : in STD_LOGIC;
        	key1_event_i : in STD_LOGIC;
        	key2_event_i : in STD_LOGIC;
        	key3_event_i : in STD_LOGIC;
        	-- UART is tied to '0' when not used
        	rx_event_i   : in STD_LOGIC := '0';
        	tx_event_i   : in STD_LOGIC := '0';
        	-- CPU interrupt interface
        	gie_i        : in  STD_LOGIC;
        	inta_i       : in  STD_LOGIC;
        	intr_o       : out STD_LOGIC;
        	-- Peripheral select
        	ic_hit_o     : out STD_LOGIC;
        	-- Bidirectional Data Bus
        	data_bus_io  : inout STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)
    	);
	end component;
--------------------------------------------------------------
	component BT_counter is
    	generic(
        N : INTEGER := 32
    	);
    	port(
        	smclk_i     : in  STD_LOGIC;
        	rst_i       : in  STD_LOGIC;
        	-- Timer control
        	bthold_i    : in  STD_LOGIC;
        	btclr_i     : in  STD_LOGIC;
        	btssel_i    : in  STD_LOGIC_VECTOR(1 downto 0);
        	-- Compare values
        	btcl0_i     : in  STD_LOGIC_VECTOR(N-1 downto 0);
        	btcl1_i     : in  STD_LOGIC_VECTOR(N-1 downto 0);
        	-- Outputs
        	btcnt_o     : out STD_LOGIC_VECTOR(N-1 downto 0);
        	equ0_o      : out STD_LOGIC;
        	equ1_o      : out STD_LOGIC
    	);
	end component;
--------------------------------------------------------------
	component PWM_BT is
    	port(
        	smclk_i     : in  STD_LOGIC;
        	rst_i       : in  STD_LOGIC;
        	-- PWM control
        	btouten_i   : in  STD_LOGIC;
        	btoutmd_i   : in  STD_LOGIC;
        	-- Compare events from BT_counter
        	equ0_i      : in  STD_LOGIC;
        	equ1_i      : in  STD_LOGIC;
        	-- Output
        	pwm_o       : out STD_LOGIC
    	);
	end component;
----------------------------------------------------------------
	component Basic_Timer is
    	generic(
        	DATA_BUS_WIDTH : integer := 32
    	);
    	port(
        	mclk_i          : in  STD_LOGIC;
        	smclk_i         : in  STD_LOGIC;
        	rst_i           : in  STD_LOGIC;
        	-- Data BUS
        	io_sel_i        : in  STD_LOGIC;
        	addr_i          : in  STD_LOGIC_VECTOR(13 downto 0);
        	MemWrite_i      : in  STD_LOGIC;
        	MemRead_i       : in  STD_LOGIC;
        	data_bus_io     : inout STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
        	-- Capture inputs
        	capin1_i        : in  STD_LOGIC;
        	capin2_i        : in  STD_LOGIC;
        	-- Outputs
        	pwm_o           : out STD_LOGIC;
        	bt_event_o      : out STD_LOGIC;
        	bt_hit_o        : out STD_LOGIC
    	);
	end component;


end aux_package;


