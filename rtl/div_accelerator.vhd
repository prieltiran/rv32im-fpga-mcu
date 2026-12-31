library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity div_accelerator is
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
end div_accelerator;

architecture structure of div_accelerator is
	component Sync is
		generic( DATA_WIDTH : integer := 32 );
		port(	clk_i, rst_i	: in  STD_LOGIC;
			read_data1_i	: in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
			read_data2_i	: in  STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
			Ain_o		: out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);
			Bin_o		: out STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0));
	end component;

	component Divider is
		generic( N : integer := 32 );
		port(	divclk_i, divrst_i, divena_i : in STD_LOGIC;
			Ain_i, Bin_i	: in  STD_LOGIC_VECTOR(N-1 downto 0);
			quotient_o	: out STD_LOGIC_VECTOR(N-1 downto 0);
			residue_o	: out STD_LOGIC_VECTOR(N-1 downto 0);
			divbusy_o	: out STD_LOGIC);
	end component;

	-- mclk domain
	type   div_state_t is (ST_IDLE, ST_START, ST_WAIT, ST_DONE);
	signal state_q		 : div_state_t;
	signal div_req_q	 : STD_LOGIC;    -- Division request from the CPU clock domain
	signal quotient_result_q : STD_LOGIC_VECTOR(N-1 downto 0);  -- Stores the final quotient result
	signal rem_result_q      : STD_LOGIC_VECTOR(N-1 downto 0);  -- Stores the final remainder result
	-- divclk domain
	signal req_s1, req_s2, req_d	: STD_LOGIC;	-- Two stages used to synchronize the division request into divclk and req_d Stores the previous request value to detect a rising edge
	signal divrst_w			: STD_LOGIC;    -- One cycle pulse that starts a new division
	signal Ain_w, Bin_w		: STD_LOGIC_VECTOR(N-1 downto 0);
	signal quotient_w, residue_w	: STD_LOGIC_VECTOR(N-1 downto 0);
	signal divbusy_w		: STD_LOGIC;
	-- Operands registered in mclk domain before crossing to divclk
	signal operand1_q : STD_LOGIC_VECTOR(N-1 downto 0);
	signal operand2_q : STD_LOGIC_VECTOR(N-1 downto 0);
begin
	SYNC_INST: Sync
	generic map( DATA_WIDTH => N )
	port map( clk_i => divclk_i, rst_i => rst_i,
		  read_data1_i =>  operand1_q, read_data2_i => operand2_q,
		  Ain_o => Ain_w, Bin_o => Bin_w );

	-- div_req from mclk domain to divclk domain
	process (divclk_i, rst_i)
	begin
		if rst_i = '1' then
			req_s1 <= '0'; req_s2 <= '0'; req_d <= '0';
		elsif (divclk_i'EVENT AND divclk_i = '1') then
			req_s1 <= div_req_q;  -- First synchronization stage
			req_s2 <= req_s1;     -- Second synchronization stage
			req_d  <= req_s2;     -- Stores the previous request value
		end if;
	end process;
	divrst_w <= req_s2 AND (NOT req_d);	-- one divclk pulse: load operands + reset core

	DIV: Divider
	generic map( N => N )
	port map( divclk_i => divclk_i, divrst_i => divrst_w, divena_i => req_s2,
		  Ain_i => Ain_w, Bin_i => Bin_w,
		  quotient_o => quotient_w, residue_o => residue_w, divbusy_o => divbusy_w );


	-- mclk control FSM request the division and wait for its completion
	process (mclk_i, rst_i)
	begin
		if rst_i = '1' then
			state_q   <= ST_IDLE;
			div_req_q <= '0';
			quotient_result_q <= (others => '0');
			rem_result_q      <= (others => '0');
			operand1_q <= (others => '0');
         operand2_q <= (others => '0');
		elsif (mclk_i'EVENT AND mclk_i = '1') then
			case state_q is
				when ST_IDLE =>
					div_req_q <= '0';
					if DIVctrl_i = '1' then
						operand1_q <= read_data1_i;
                  operand2_q <= read_data2_i;
						state_q   <= ST_START;
					end if;
				when ST_START =>			-- Waits until the divider starts working
					div_req_q <= '1';
					if divbusy_w = '1' then
						state_q <= ST_WAIT;
					end if;
				when ST_WAIT =>				 -- Waits until the division is finished
					div_req_q <= '1';
					if divbusy_w = '0' then
							quotient_result_q <= quotient_w; -- Saves the quotient
        					rem_result_q      <= residue_w;  -- Saves the remainder
							div_req_q 	  <= '0';
							state_q   	  <= ST_DONE;
					end if;
				when ST_DONE =>				-- Division is complete and the result is ready
					div_req_q <= '0';
					state_q <= ST_IDLE;
			end case;
		end if;
	end process;

	-- DIVbusy the CPU is stalled while the accelerator has not finished yet
	DIVbusy_o  <= '1' when (DIVctrl_i = '1' AND state_q /= ST_DONE) else '0';
	Quotient_o <= quotient_result_q;
	Rem_o      <= rem_result_q;

end structure;
