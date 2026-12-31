library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.cond_compilation_package.all;


entity RV32IMscMCU is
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

	port(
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
		-- outputs for ModelSim/SignalTap
		pc_o		: out STD_LOGIC_VECTOR(PC_WIDTH-1 downto 0);
		instruction_o	: out STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
		mclk_cnt_o	: out STD_LOGIC_VECTOR(CLK_CNT_WIDTH-1 downto 0)
	);

end RV32IMscMCU;

architecture behave of RV32IMscMCU is
	-- Clock signals
	signal mclk_w		: STD_LOGIC;
	signal smclk_w		: STD_LOGIC;
	signal divclk_w		: STD_LOGIC;
	-- Internal active high reset
	signal rst_w	: STD_LOGIC;
	-- Data Memory BUS signals
	signal data_addr_w	: STD_LOGIC_VECTOR(13 downto 0);
	signal data_wr_w	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	signal mem_read_w	: STD_LOGIC;
	signal mem_write_w	: STD_LOGIC;
	signal io_sel_w		: STD_LOGIC;
	signal gpio_hit_w	: STD_LOGIC;
	-- Bidirectional Data BUS
	signal data_bus_w	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	-- Data read from the BUS by the CPU
	signal cpu_data_rd_w	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	-- BUS enable signals
	signal cpu_bus_en_w	: STD_LOGIC;
	-- Divider accelerator signals
	signal div_ctrl_w	: STD_LOGIC;
	signal div_busy_w	: STD_LOGIC;
	signal quotient_w	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	signal rem_w		: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	signal read_data1_w	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	signal read_data2_w	: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
	-- Interrupt signals 
	signal intr_w		: STD_LOGIC; 
	signal inta_w		: STD_LOGIC; 
	signal gie_w		: STD_LOGIC; 
	-- Pushbutton interrupt events 
	signal key1_event_w	: STD_LOGIC; 
	signal key2_event_w	: STD_LOGIC; 
	signal key3_event_w	: STD_LOGIC; 
	-- Basic Timer interrupt event
	signal bt_event_w 	: STD_LOGIC; 
begin
	-- Reset, KEY0 is active low on the FPGA,in ModelSim the reset signal is used as active high.
	rst_w <= NOT rst_i WHEN MODELSIM = 0 ELSE rst_i;

	-- Clock Tree
	CLK_TREE : entity work.clock_tree
	generic map(
		MODELSIM => MODELSIM
	)
	port map(
		baseclk_i => clk_i,		-- 50 MHz board clock
		areset_i  => rst_w,
		mclk_o    => mclk_w,		-- CPU clock
		smclk_o   => smclk_w,		-- Peripheral clock
		divclk_o  => divclk_w,		-- divider clock
		locked_o  => open
	);

	-- RV32IM single cycle CPU core
	CPU : entity work.RV32IM_CORE
	generic map(
		WORD_GRANULARITY => WORD_GRANULARITY,
		DATA_BUS_WIDTH    => DATA_BUS_WIDTH,
		ITCM_ADDR_WIDTH   => ITCM_ADDR_WIDTH,
		DTCM_ADDR_WIDTH   => DTCM_ADDR_WIDTH,
		PC_WIDTH          => PC_WIDTH,
		MA_WIDTH          => MA_WIDTH,
		DATA_WORDS_NUM    => DATA_WORDS_NUM,
		CLK_CNT_WIDTH     => CLK_CNT_WIDTH
	)
	port map(
		-- Inputs from the MCU
		rst_i		=> rst_w,
		clk_i		=> mclk_w,
		io_data_rd_i	=> cpu_data_rd_w,
		intr_i		=> intr_w,
		-- Inputs from the divider accelerator
		div_busy_i	=> div_busy_w,
		quotient_i	=> quotient_w,
		rem_i		=> rem_w,
		-- outputs
		pc_o		=> pc_o,
		instruction_o	=> instruction_o,
		RegWrite_ctrl_o	=> open,
		Branch_ctrl_o	=> open,
		read_data1_o	=> read_data1_w,
		read_data2_o	=> read_data2_w,
		write_data_o	=> open,
		alu_res_o	=> open,
		brTaken_o	=> open,
		dtcm_addr_o	=> open,
		dtcm_data_wr_o	=> open,
		dtcm_data_rd_o	=> open,
		wb_res_o	=> open,
		mclk_cnt_o	=> mclk_cnt_o,
		mul_ctrl_o	=> open,
		mul_res_o	=> open,
		-- Divider accelerator interface
		div_ctrl_o	=> div_ctrl_w,
		-- Interrupt interface 
		inta_o		=> inta_w, 
		gie_o		=> gie_w, 
		-- Data Memory BUS
		data_addr_o	=> data_addr_w,
		data_wr_o	=> data_wr_w,
		MemRead_ctrl_o	=> mem_read_w,
		MemWrite_ctrl_o	=> mem_write_w
	);

	-- CPU connection to the bidirectional Data BUS
	cpu_bus_en_w <= mem_write_w AND io_sel_w;

	CPU_BIDIR : entity work.BidirPin
	generic map(
		width => DATA_BUS_WIDTH
		   )
	port map(
		Dout	=> data_wr_w,
		en	=> cpu_bus_en_w,
		Din	=> cpu_data_rd_w,
		IOpin	=> data_bus_w
		);

	-- Divider Accelerator
	DIV_ACC : entity work.div_accelerator
	generic map(
		N => DATA_BUS_WIDTH
	)
	port map(
		--Inputs
		mclk_i		=> mclk_w,
		divclk_i	=>  divclk_w,
		rst_i		=> rst_w,
		DIVctrl_i	=> div_ctrl_w,
		read_data1_i	=> read_data1_w,	-- Dividend
		read_data2_i	=> read_data2_w,	-- Divisor
		--Outputs
		Quotient_o	=> quotient_w,
		Rem_o		=> rem_w,
		DIVbusy_o	=> div_busy_w
	);

	-- Data Memory BUS I/O region select : A13 = '0' is DTCM region ,A13 = '1' is I/O region
	io_sel_w <= data_addr_w(13);

	-- GPIO: PORT_LEDR, PORT_HEX0 to HEX5 and PORT_SW
	U_GPIO : entity work.GPIO
	generic map(
		DATA_BUS_WIDTH => DATA_BUS_WIDTH
	)
	port map(
		wrclk_i		=> smclk_w,
		rst_i		=> rst_w,
		io_sel_i	=> io_sel_w,
		addr_i		=> data_addr_w,
		data_bus_io 	=> data_bus_w,
		MemWrite_i	=> mem_write_w,
		MemRead_i	=> mem_read_w,
		-- physical pins
		SW_i		=> SW_i,
		LEDR_o		=> LEDR_o,
		HEX0_o		=> HEX0_o,
		HEX1_o		=> HEX1_o,
		HEX2_o		=> HEX2_o,
		HEX3_o		=> HEX3_o,
		HEX4_o		=> HEX4_o,
		HEX5_o		=> HEX5_o,
		-- bus read back
		gpio_hit_o	=> gpio_hit_w
		
	);

	-- Pushbuttons 
	U_PB : entity work.pushbuttons 
	generic map( 
		DATA_BUS_WIDTH => DATA_BUS_WIDTH 
	) 
	port map( 
		clk_i		=> mclk_w, 
		rst_i		=> rst_w, 
		key1_i		=> KEY_i(1), 
		key2_i		=> KEY_i(2), 
		key3_i		=> KEY_i(3), 
		io_sel_i	=> io_sel_w, 
		addr_i		=> data_addr_w, 
		MemRead_i	=> mem_read_w,
		key1_event_o	=> key1_event_w, 
		key2_event_o	=> key2_event_w, 
		key3_event_o	=> key3_event_w, 
		pb_hit_o	=> open, 
		data_bus_io	=> data_bus_w 
	);

	-- Interrupt Controller 
	U_IC : entity work.interrupt_controller
	generic map( 
		DATA_BUS_WIDTH => DATA_BUS_WIDTH 
	) 
	port map( 
		clk_i			=> mclk_w, 
		rst_i			=> rst_w, 
		io_sel_i		=> io_sel_w, 
		addr_i			=> data_addr_w, 
		MemWrite_i		=> mem_write_w, 
		MemRead_i		=> mem_read_w, 
		bt_event_i 		=> bt_event_w, 
		key1_event_i		=> key1_event_w, 
		key2_event_i		=> key2_event_w, 
		key3_event_i		=> key3_event_w, 
		rx_event_i		=> '0', 
		tx_event_i		=> '0', 
		gie_i			=> gie_w,
		inta_i			=> inta_w, 
		intr_o			=> intr_w, 
		ic_hit_o		=> open, 
		data_bus_io		=> data_bus_w 
	); 

	-- Basic Timer 
	U_BT : entity work.Basic_Timer 
	generic map(
    		DATA_BUS_WIDTH => DATA_BUS_WIDTH 
		) 
	port map( 
    		mclk_i          => mclk_w, 
    		smclk_i         => smclk_w, 
    		rst_i           => rst_w, 
    		-- Shared Data BUS
    		io_sel_i        => io_sel_w, 
    		addr_i          => data_addr_w, 
    		MemWrite_i      => mem_write_w, 
    		MemRead_i       => mem_read_w, 
    		data_bus_io     => data_bus_w, 
    		-- Capture inputs
    		capin1_i        => CAPIN1_i, 
    		capin2_i        => CAPIN2_i, 
    		-- Outputs
    		pwm_o           => PWM_o, 
    		bt_event_o      => bt_event_w, 
    		bt_hit_o        => open 
		); 
	

end behave;
