library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.io_map_package.all;


entity Basic_Timer is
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
end Basic_Timer;


architecture behave of Basic_Timer is
    -- Memory mapped registers mclk domain
    signal btctl1_q     : STD_LOGIC_VECTOR(7 downto 0);
    signal btctl2_q     : STD_LOGIC_VECTOR(7 downto 0);
    signal btcmpr0_q    : STD_LOGIC_VECTOR(31 downto 0);
    signal btcmpr1_q    : STD_LOGIC_VECTOR(31 downto 0);
    signal btcl0_q      : STD_LOGIC_VECTOR(31 downto 0);
    signal btcl1_q      : STD_LOGIC_VECTOR(31 downto 0);
    -- Registers synchronized to smclk
    signal btctl1_s1    : STD_LOGIC_VECTOR(7 downto 0);
    signal btctl1_s2    : STD_LOGIC_VECTOR(7 downto 0);
    signal btctl2_s1    : STD_LOGIC_VECTOR(7 downto 0);
    signal btctl2_s2    : STD_LOGIC_VECTOR(7 downto 0);
    signal btcl0_s1     : STD_LOGIC_VECTOR(31 downto 0);
    signal btcl0_s2     : STD_LOGIC_VECTOR(31 downto 0);
    signal btcl1_s1     : STD_LOGIC_VECTOR(31 downto 0);
    signal btcl1_s2     : STD_LOGIC_VECTOR(31 downto 0);
    -- Timer control
    signal btoutmd_w    : STD_LOGIC;
    signal btouten_w    : STD_LOGIC;
    signal bthold_w     : STD_LOGIC;
    signal btclr_w      : STD_LOGIC;
    signal btssel_w     : STD_LOGIC_VECTOR(1 downto 0);
    signal btint_w      : STD_LOGIC_VECTOR(1 downto 0);
    signal capmd_w      : STD_LOGIC_VECTOR(1 downto 0);
    signal capisel_w    : STD_LOGIC_VECTOR(1 downto 0);
    -- Counter
    signal btcnt_w      : STD_LOGIC_VECTOR(31 downto 0);
    signal equ0_w       : STD_LOGIC;
    signal equ1_w       : STD_LOGIC;
    -- Capture
    signal capin1_s1    : STD_LOGIC;
    signal capin1_s2    : STD_LOGIC;
    signal capin2_s1    : STD_LOGIC;
    signal capin2_s2    : STD_LOGIC;
    signal capin_w      : STD_LOGIC;
    signal capin_d_q    : STD_LOGIC;
    signal cap_event_w  : STD_LOGIC;
    signal btcapr_q      : STD_LOGIC_VECTOR(31 downto 0);
    signal btcapr_m1    : STD_LOGIC_VECTOR(31 downto 0);
    signal btcapr_m2    : STD_LOGIC_VECTOR(31 downto 0);
    -- Interrupt CDC
    signal bt_event_smclk_w : STD_LOGIC;
    signal event_toggle_q   : STD_LOGIC;
    signal event_sync1_q    : STD_LOGIC;
    signal event_sync2_q    : STD_LOGIC;
    signal event_sync3_q    : STD_LOGIC;
    -- Address decode
    signal cs_ctl1_w    : STD_LOGIC;
    signal cs_ctl2_w    : STD_LOGIC;
    signal cs_cmp0_w    : STD_LOGIC;
    signal cs_cmp1_w    : STD_LOGIC;
    signal cs_capr_w    : STD_LOGIC;
    signal bt_hit_w     : STD_LOGIC;
    -- Bidirectional BUS
    signal bt_data_in_w : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal bt_data_out_w: STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal bt_bus_en_w  : STD_LOGIC;

begin
    -- Address decode
    cs_ctl1_w <= '1' when (io_sel_i = '1' and addr_i = ADDR_BTCTL1) else '0';
    cs_ctl2_w <= '1' when (io_sel_i = '1' and addr_i = ADDR_BTCTL2) else '0';
    cs_cmp0_w <= '1' when (io_sel_i = '1' and addr_i = ADDR_BTCMPR0) else '0';
    cs_cmp1_w <= '1' when (io_sel_i = '1' and addr_i = ADDR_BTCMPR1) else '0';
    cs_capr_w <= '1' when (io_sel_i = '1' and addr_i = ADDR_BTCAPR) else '0';

    bt_hit_w <= cs_ctl1_w or cs_ctl2_w or cs_cmp0_w or cs_cmp1_w or cs_capr_w;

    bt_hit_o <= bt_hit_w;

    -- Memory mapped registers
    process(mclk_i, rst_i)
    begin
        if rst_i = '1' then

            btctl1_q  <= (others => '0');
            btctl2_q  <= (others => '0');
            btcmpr0_q <= (others => '0');
            btcmpr1_q <= (others => '0');
            btcl0_q   <= (others => '0');
            btcl1_q   <= (others => '0');
        elsif rising_edge(mclk_i) then
            if (cs_ctl1_w = '1' and MemWrite_i = '1') then
                btctl1_q <= bt_data_in_w(7 downto 0);
            end if;
            if (cs_ctl2_w = '1' and MemWrite_i = '1') then
                btctl2_q(3 downto 0) <= bt_data_in_w(3 downto 0);
                btctl2_q(7 downto 4) <= (others => '0');
            end if;
            -- BTCMPR0 is automatically transferred to BTCL0
            if (cs_cmp0_w = '1' and MemWrite_i = '1') then
                btcmpr0_q <= bt_data_in_w;
                btcl0_q   <= bt_data_in_w;
            end if;
            -- BTCMPR1 is automatically transferred to BTCL1
            if (cs_cmp1_w = '1' and MemWrite_i = '1') then
                btcmpr1_q <= bt_data_in_w;
                btcl1_q   <= bt_data_in_w;
            end if;
        end if;
    end process;

    -- Synchronize timer configuration from MCLK to SMCLK
    process(smclk_i, rst_i)
    begin
        if rst_i = '1' then
            btctl1_s1 <= (others => '0');
            btctl1_s2 <= (others => '0');
            btctl2_s1 <= (others => '0');
            btctl2_s2 <= (others => '0');
            btcl0_s1 <= (others => '0');
            btcl0_s2 <= (others => '0');
            btcl1_s1 <= (others => '0');
            btcl1_s2 <= (others => '0');
        elsif rising_edge(smclk_i) then
            btctl1_s1 <= btctl1_q;
            btctl1_s2 <= btctl1_s1;
            btctl2_s1 <= btctl2_q;
            btctl2_s2 <= btctl2_s1;
            btcl0_s1 <= btcl0_q;
            btcl0_s2 <= btcl0_s1;
            btcl1_s1 <= btcl1_q;
            btcl1_s2 <= btcl1_s1;
        end if;
    end process;

    -- Control register fields
    btoutmd_w <= btctl1_s2(7);
    btouten_w <= btctl1_s2(6);
    bthold_w  <= btctl1_s2(5);
    btssel_w  <= btctl1_s2(4 downto 3);
    btclr_w   <= btctl1_s2(2);
    btint_w   <= btctl1_s2(1 downto 0);
    capmd_w   <= btctl2_s2(3 downto 2);
    capisel_w <= btctl2_s2(1 downto 0);

    -- Timer Counter
    U_COUNTER : entity work.BT_counter
    generic map(
        N => 32
    )
    port map(
        smclk_i  => smclk_i,
        rst_i    => rst_i,
        bthold_i => bthold_w,
        btclr_i  => btclr_w,
        btssel_i => btssel_w,
        btcl0_i  => btcl0_s2,
        btcl1_i  => btcl1_s2,
        btcnt_o  => btcnt_w,
        equ0_o   => equ0_w,
        equ1_o   => equ1_w
    );

    -- PWM
    U_PWM : entity work.PWM_BT
    port map(
        smclk_i   => smclk_i,
        rst_i     => rst_i,
        btouten_i => btouten_w,
        btoutmd_i => btoutmd_w,
        equ0_i    => equ0_w,
        equ1_i    => equ1_w,
        pwm_o     => pwm_o
    );

    -- Synchronize external capture inputs to smclk
    process(smclk_i, rst_i)
    begin
        if rst_i = '1' then
            capin1_s1 <= '0';
            capin1_s2 <= '0';
            capin2_s1 <= '0';
            capin2_s2 <= '0';
        elsif rising_edge(smclk_i) then
            capin1_s1 <= capin1_i;
            capin1_s2 <= capin1_s1;
            capin2_s1 <= capin2_i;
            capin2_s2 <= capin2_s1;
        end if;
    end process;

    -- Capture input select
    with capisel_w select
        capin_w <= capin1_s2 when "00",
                   capin2_s2 when "01",
                   '1'       when "10",
                   '0'       when others;

    -- Capture mode
    cap_event_w <= '1' when (capmd_w = "01" and capin_w = '1' and capin_d_q = '0') else
        	   '1' when (capmd_w = "10" and capin_w = '0' and capin_d_q = '1') else
		   '0';

    -- Capture BTCNT into BTCAPR
    process(smclk_i, rst_i)
    begin
        if rst_i = '1' then
            capin_d_q <= '0';
            btcapr_q  <= (others => '0');
        elsif rising_edge(smclk_i) then
            capin_d_q <= capin_w;
            if cap_event_w = '1' then
                btcapr_q <= btcnt_w;
            end if;
        end if;
    end process;

    -- Synchronize BTCAPR to mclk for CPU read
    process(mclk_i, rst_i)
    begin
        if rst_i = '1' then
            btcapr_m1 <= (others => '0');
            btcapr_m2 <= (others => '0');
        elsif rising_edge(mclk_i) then
            btcapr_m1 <= btcapr_q;
            btcapr_m2 <= btcapr_m1;
        end if;
    end process;

    -- Select Basic Timer interrupt source
    with btint_w select
        bt_event_smclk_w <= equ0_w      when "00",
                            equ1_w      when "01",
                            cap_event_w when others;

    -- Convert the smclk event to a toggle
    process(smclk_i, rst_i)
    begin
        if rst_i = '1' then
            event_toggle_q <= '0';
        elsif rising_edge(smclk_i) then
            if bt_event_smclk_w = '1' then
                event_toggle_q <= not event_toggle_q;
            end if;
        end if;
    end process;

    -- clock domain from smclk to mclk
    process(mclk_i, rst_i)
    begin
        if rst_i = '1' then
            event_sync1_q <= '0';
            event_sync2_q <= '0';
            event_sync3_q <= '0';
        elsif rising_edge(mclk_i) then
            event_sync1_q <= event_toggle_q;
            event_sync2_q <= event_sync1_q;
            event_sync3_q <= event_sync2_q;
        end if;
    end process;

    -- One MCLK pulse for every detected timer event
    bt_event_o <= event_sync2_q xor event_sync3_q;


    -- BUS read
    bt_data_out_w <= (DATA_BUS_WIDTH-1 downto 8 => '0') & btctl1_q  when cs_ctl1_w = '1' else
                     (DATA_BUS_WIDTH-1 downto 8 => '0') & btctl2_q  when cs_ctl2_w = '1' else
                     btcmpr0_q                                      when cs_cmp0_w = '1' else
                     btcmpr1_q                                      when cs_cmp1_w = '1' else
                     btcapr_m2                                      when cs_capr_w = '1' else
                     (others => '0');


    bt_bus_en_w <= MemRead_i and bt_hit_w;


    TIMER_BIDIR : entity work.BidirPin
    generic map(
        width => DATA_BUS_WIDTH
    )
    port map(
        Dout  => bt_data_out_w,
        en    => bt_bus_en_w,
        Din   => bt_data_in_w,
        IOpin => data_bus_io
    );


end behave;