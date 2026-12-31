library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.cond_compilation_package.all;

entity clock_tree IS
	generic(
		MODELSIM : integer := G_MODELSIM
	);
	port(
		--Inputs
		baseclk_i	: in 	STD_LOGIC;	-- 50MHz board clock
		areset_i	: in 	STD_LOGIC;
		--Outputs
		mclk_o		: out	STD_LOGIC;	-- CPU clock
		smclk_o		: out	STD_LOGIC;	-- peripherals clock
		divclk_o	: out	STD_LOGIC;	-- division accelerator clock (fast)
		locked_o	: out	STD_LOGIC
	);
end clock_tree;

architecture structure of clock_tree is
	component PLL is
		port(	areset	: in  STD_LOGIC := '0';
			inclk0	: in  STD_LOGIC := '0';
			c0	: out STD_LOGIC;
			locked	: out STD_LOGIC );
	end component;

	component DIV_PLL is
		port(	areset	: in  STD_LOGIC := '0';
			inclk0	: in  STD_LOGIC := '0';
			c0	: out STD_LOGIC;
			locked	: out STD_LOGIC
		);
	end component;

	signal mclk_w, smclk_w, divclk_w		: STD_LOGIC;
	signal lock_m_w, lock_s_w, lock_d_w		: STD_LOGIC;
begin
	G_FPGA : if (MODELSIM = 0) generate
		MCLK_PLL   : PLL port map( areset => areset_i, inclk0 => baseclk_i, c0 => mclk_w,   locked => lock_m_w );
		SMCLK_PLL  : PLL port map( areset => areset_i, inclk0 => baseclk_i, c0 => smclk_w,  locked => lock_s_w );
		DIVCLK_PLL : DIV_PLL port map( areset => areset_i, inclk0 => baseclk_i, c0 => divclk_w, locked => lock_d_w );
		locked_o <= lock_m_w AND lock_s_w AND lock_d_w;
	else generate
		-- ModelSim / GHDL : bypass the PLLs
		mclk_w   <= baseclk_i;
		smclk_w  <= baseclk_i;
		divclk_w <= baseclk_i;
		locked_o <= '1';
	end generate;

	mclk_o   <= mclk_w;
	smclk_o  <= smclk_w;
	divclk_o <= divclk_w;
end structure;
