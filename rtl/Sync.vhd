library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Sync is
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
end Sync;

architecture behave of Sync is
	signal Ads_q, Bds_q	: STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);	-- first stage (Ds)
	signal Aout_q, Bout_q	: STD_LOGIC_VECTOR(DATA_WIDTH-1 downto 0);	-- second stage (stable)
begin
	process (clk_i, rst_i)
	begin
		if rst_i = '1' then
			Ads_q  <= (others => '0');
			Bds_q  <= (others => '0');
			Aout_q <= (others => '0');
			Bout_q <= (others => '0');
		elsif (clk_i'EVENT AND clk_i = '1') then
			Ads_q  <= read_data1_i;		-- Din to Ds
			Bds_q  <= read_data2_i;
			Aout_q <= Ads_q;		-- Ds to Dout(stable)
			Bout_q <= Bds_q;
		end if;
	end process;

	Ain_o <= Aout_q;
	Bin_o <= Bout_q;
end behave;
