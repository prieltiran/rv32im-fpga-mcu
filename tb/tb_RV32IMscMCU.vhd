library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;
use work.cond_compilation_package.all;


entity tb_RV32IMscMCU is
    generic(
        clk_period : time := 20 ns      -- 50 MHz board clock
    );
end tb_RV32IMscMCU;


architecture behave of tb_RV32IMscMCU is

    -- Inputs
    signal clk_s       : std_logic := '0';
    signal rst_s       : std_logic := '1';
    signal sw_s        : std_logic_vector(7 downto 0) := (others => '0');

    -- KEY1-KEY3 are active low
    signal key_s       : std_logic_vector(3 downto 1) := (others => '1');

    -- Basic Timer capture inputs
    signal capin1_s    : std_logic := '0';
    signal capin2_s    : std_logic := '0';

    -- GPIO outputs
    signal ledr_s      : std_logic_vector(7 downto 0);
    signal hex0_s      : std_logic_vector(6 downto 0);
    signal hex1_s      : std_logic_vector(6 downto 0);
    signal hex2_s      : std_logic_vector(6 downto 0);
    signal hex3_s      : std_logic_vector(6 downto 0);
    signal hex4_s      : std_logic_vector(6 downto 0);
    signal hex5_s      : std_logic_vector(6 downto 0);

    -- Basic Timer PWM output
    signal pwm_s       : std_logic;

    -- Debug outputs
    signal pc_s          : std_logic_vector(G_PC_WIDTH-1 downto 0);
    signal instruction_s : std_logic_vector(31 downto 0);
    signal mclk_cnt_s    : std_logic_vector(15 downto 0);

begin

    DUT : entity work.RV32IMscMCU
    generic map(
        MODELSIM => 1
    )
    port map(
        clk_i           => clk_s,
        rst_i           => rst_s,
        SW_i            => sw_s,
        KEY_i           => key_s,
        CAPIN1_i        => capin1_s,
        CAPIN2_i        => capin2_s,
        LEDR_o          => ledr_s,
        HEX0_o          => hex0_s,
        HEX1_o          => hex1_s,
        HEX2_o          => hex2_s,
        HEX3_o          => hex3_s,
        HEX4_o          => hex4_s,
        HEX5_o          => hex5_s,
        PWM_o           => pwm_s,
        pc_o            => pc_s,
        instruction_o   => instruction_s,
        mclk_cnt_o      => mclk_cnt_s
    );

    clk_s <= not clk_s after clk_period/2;

    reset_proc : process
    begin
        rst_s <= '1';
        wait for 4 * clk_period;
        rst_s <= '0';

        wait;
    end process;


    stimulus_proc : process
    begin

        -- Default values
        sw_s     <= x"00";
        key_s    <= "111";
        capin1_s <= '0';
        capin2_s <= '0';
        wait until rst_s = '0';
        wait for 10 us;

        -- OPTION 1 : GPIO / SWITCH TEST
        -- SW = 0x01
        --sw_s <= x"01";
        --wait for 50 us;

        -- SW = 0x02
        --sw_s <= x"02";
        --wait for 50 us;

        -- SW = 0x00
        --sw_s <= x"00";
        --wait for 50 us;

        -- OPTION 2 : Interrupt is generated when KEY1 is RELEASED
        --key_s(1) <= '0';       -- press KEY1
        --wait for 200 ns;
        --key_s(1) <= '1';       -- release KEY1
        --wait for 50 us;


        -- OPTION 3 : Interrupt is generated when KEY2 is RELEASED
        --key_s(2) <= '0';       -- press KEY2
        --wait for 200 ns;
        --key_s(2) <= '1';       -- release KEY2
        --wait for 50 us;


        -- OPTION 4 : Interrupt is generated when KEY3 is RELEASED
        --key_s(3) <= '0';       -- press KEY3
        --wait for 200 ns;
        --key_s(3) <= '1';       -- release KEY3
        --wait for 50 us;


        -- OPTION 5 : Several press of KEY1
        --key_s(1) <= '0';
        --wait for 200 ns;
        --key_s(1) <= '1';
        --wait for 50 us;

        --key_s(1) <= '0';
        --wait for 200 ns;
        --key_s(1) <= '1';
        --wait for 50 us;

        --key_s(1) <= '0';
        --wait for 200 ns;
        --key_s(1) <= '1';
        --wait for 50 us;

	-- OPTION 6 : Several press of KEY2
        --key_s(2) <= '0';
        --wait for 200 ns;
        --key_s(2) <= '1';
        --wait for 50 us;

        --key_s(2) <= '0';
        --wait for 200 ns;
        --key_s(2) <= '1';
        --wait for 50 us;

        --key_s(2) <= '0';
        --wait for 200 ns;
        --key_s(2) <= '1';
        --wait for 50 us;


	-- OPTION 7 : Several press of KEY3
        --key_s(3) <= '0';
        --wait for 200 ns;
        --key_s(3) <= '1';
        --wait for 50 us;

        --key_s(3) <= '0';
        --wait for 200 ns;
        --key_s(3) <= '1';
        --wait for 50 us;

        --key_s(3) <= '0';
        --wait for 200 ns;
        --key_s(3) <= '1';
        --wait for 50 us;


        -- OPTION 8 : KEY1 -> KEY2 -> KEY3
        -- KEY1
        --key_s(1) <= '0';
        --wait for 200 ns;
        --key_s(1) <= '1';
        --wait for 50 us;

        -- KEY2
        --key_s(2) <= '0';
        --wait for 200 ns;
        --key_s(2) <= '1';
        --wait for 50 us;

        -- KEY3
        --key_s(3) <= '0';
        --wait for 200 ns;
        --key_s(3) <= '1';
        --wait for 50 us;


        -- OPTION 9 : CAPIN1 RISING EDGE
        --capin1_s <= '0';
        --wait for 10 us;
        --capin1_s <= '1';       -- rising edge
        --wait for 200 ns;
        --capin1_s <= '0';
        --wait for 50 us;


        -- OPTION 10 : CAPIN1 FALLING EDGE
        --capin1_s <= '1';
        --wait for 10 us;
        --capin1_s <= '0';       -- falling edge
        --wait for 50 us;


        -- OPTION 11 : CAPIN2 RISING EDGE
        --capin2_s <= '0';
        --wait for 10 us;
        --capin2_s <= '1';
        --wait for 200 ns;
        --capin2_s <= '0';
        --wait for 50 us;



        -- OPTION 12 : Long wait for timer
        --wait for 450 ms;

        wait;
    end process;

end behave;