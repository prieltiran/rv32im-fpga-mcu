library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Divider is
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
end Divider;

architecture behave of Divider is
	signal dividend_q	: STD_LOGIC_VECTOR(N-1 downto 0);	-- Stores the dividend and shifts it left during the division process
	signal divisor_q	: STD_LOGIC_VECTOR(N-1 downto 0);	-- Stores the divisor during the whole division process (it stays constant)
	signal quotient_q	: STD_LOGIC_VECTOR(N-1 downto 0);	-- Builds the quotient bit by bit during the division
	signal residue_q	: STD_LOGIC_VECTOR(N-1 downto 0);	-- Stores the partial remainder after each division step
	signal cnt_q		: STD_LOGIC_VECTOR(7 downto 0);		-- Counts the number of division iterations
	signal busy_q		: STD_LOGIC;                            -- Indicates that the divider is currently working
begin
	process(divclk_i)
		variable shifted_v : STD_LOGIC_VECTOR(N downto 0);      -- The last Reminder + next bit
		variable divisorx_v : STD_LOGIC_VECTOR(N downto 0);     -- Extended divisor used for comparison with the shifted remainder
	begin
		if (divclk_i'EVENT AND divclk_i = '1') then
			if (divrst_i = '1') then
				-- load of the operands and reset of the divider registers
				dividend_q	<= Ain_i;
				divisor_q	<= Bin_i;
				quotient_q	<= (others => '0');
				residue_q	<= (others => '0');
				cnt_q		<= (others => '0');
				busy_q		<= '1';
			elsif (busy_q = '1' AND divena_i = '1') then
				shifted_v  := residue_q & dividend_q(N-1);     -- Takes the next dividend bit and adds it to the remainder
				divisorx_v := '0' & divisor_q;                 -- Makes the divisor the same size as shifted_v
				dividend_q <= dividend_q(N-2 downto 0) & '0';  -- Shifts the dividend to get the next bit (because the last MSB is used already)
				if (shifted_v >= divisorx_v) then              -- Checks if the current remainder is large enough to subtract the divisor
					residue_q  <= shifted_v(N-1 downto 0) - divisor_q;     -- Subtracts the divisor from the current remainder 
					quotient_q <= quotient_q(N-2 downto 0) & '1';          -- Adds '1' to the quotient because the subtraction was possible
				else
					residue_q  <= shifted_v(N-1 downto 0);                 -- Keeps the current remainder because subtraction is not possible
					quotient_q <= quotient_q(N-2 downto 0) & '0';          -- Adds '0' to the quotient
				end if;
				-- N iterations of shift subtract
				if (cnt_q = N-1) then
					busy_q <= '0';
				else
					cnt_q  <= cnt_q + 1;
				end if;
			end if;
		end if;
	end process;

	quotient_o	<= quotient_q;
	residue_o	<= residue_q;
	divbusy_o	<= busy_q;
end behave;
