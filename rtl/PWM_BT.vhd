library ieee;
use ieee.std_logic_1164.all;


entity PWM_BT is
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

end PWM_BT;


architecture behave of PWM_BT is
    signal pwm_q : STD_LOGIC;
begin

    process(smclk_i, rst_i)
    begin
        if rst_i = '1' then
            pwm_q <= '0';
        elsif rising_edge(smclk_i) then
            if btouten_i = '1' then  -- Update PWM only when output is enabled
                -- BTCL0 is the end of the timer period
                if equ0_i = '1' then
                    pwm_q <= btoutmd_i;
                -- BTCL1 is the second compare point
                elsif equ1_i = '1' then
                    pwm_q <= not btoutmd_i;
                end if;
            end if;
        end if;
    end process;

    pwm_o <= pwm_q;

end behave;