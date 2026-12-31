library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity BT_counter is
    generic(
        N : integer := 32
    );
    port(
        smclk_i     : in  std_logic;
        rst_i       : in  std_logic;
        -- Timer control
        bthold_i    : in  std_logic;
        btclr_i     : in  std_logic;
        btssel_i    : in  std_logic_vector(1 downto 0);
        -- Compare values
        btcl0_i     : in  std_logic_vector(N-1 downto 0);
        btcl1_i     : in  std_logic_vector(N-1 downto 0);
        -- Outputs
        btcnt_o     : out std_logic_vector(N-1 downto 0);
        equ0_o      : out std_logic;
        equ1_o      : out std_logic
    );

end BT_counter;


architecture behave of BT_counter is
    signal btcnt_q  : unsigned(N-1 downto 0);
    signal presc_q  : unsigned(2 downto 0);
    signal tick_w   : std_logic;
    signal equ0_w   : std_logic;
    signal equ1_w   : std_logic;
begin
    -- Clock divider enable
    tick_w <= '1'                       when btssel_i = "00" else
              presc_q(0)                when btssel_i = "01" else
              presc_q(0) and presc_q(1) when btssel_i = "10" else
              presc_q(0) and presc_q(1) and presc_q(2);

    -- Compare signals
    equ0_w <= '1' when (bthold_i = '0' and btclr_i  = '0' and tick_w   = '1' and btcnt_q >= unsigned(btcl0_i)) else '0';
    equ1_w <= '1' when (bthold_i = '0' and btclr_i  = '0' and tick_w   = '1' and btcnt_q = unsigned(btcl1_i)) else '0';


    process(smclk_i, rst_i)
    begin
        if rst_i = '1' then
            btcnt_q <= (others => '0');
            presc_q <= (others => '0');
        elsif rising_edge(smclk_i) then
            presc_q <= presc_q + 1; -- Prescaler runs from smclk 
            -- BTCLR clears the timer counter
            if btclr_i = '1' then
                btcnt_q <= (others => '0');
            -- BTHOLD keeps BTCNT unchanged
            elsif bthold_i = '0' then
                -- Count only on the selected timer tick
                if tick_w = '1' then
                    -- BTCL0 is the end of the timer period
                    if equ0_w = '1' then
                        btcnt_q <= (others => '0');
                    else
                        btcnt_q <= btcnt_q + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    -- Outputs
    btcnt_o <= std_logic_vector(btcnt_q);
    equ0_o  <= equ0_w;
    equ1_o  <= equ1_w;

end behave;