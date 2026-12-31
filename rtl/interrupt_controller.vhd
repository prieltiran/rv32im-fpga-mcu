library IEEE;
use IEEE.STD_LOGIC_1164.all;
use work.io_map_package.all;

entity interrupt_controller is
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
end interrupt_controller;

architecture behave of interrupt_controller is
    -- Interrupt controller registers
    signal ie_q       		: STD_LOGIC_VECTOR(7 downto 0);
    signal irq_q      		: STD_LOGIC_VECTOR(7 downto 0);
    signal ifg_w      		: STD_LOGIC_VECTOR(7 downto 0);
    signal type_w     		: STD_LOGIC_VECTOR(7 downto 0);
    -- Interrupt source events
    signal events_w   		: STD_LOGIC_VECTOR(7 downto 0);
    -- Address decoding
    signal cs_ie_w    		: STD_LOGIC;
    signal cs_ifg_w   		: STD_LOGIC;
    signal cs_type_w  		: STD_LOGIC;
    signal wr_ie_w    		: STD_LOGIC;
    signal wr_ifg_w   		: STD_LOGIC;
    -- INTA falling edge detection 
    signal inta_d_q          	: STD_LOGIC;
    -- Stores the TYPE of the interrupt that is currently being serviced
    signal serv_type_q       	: STD_LOGIC_VECTOR(7 downto 0);
    -- High during Cycle 1 of the interrupt service protocol
    signal serv_cycle1_q     	: STD_LOGIC;
    -- Bidirectional Data Bus
    signal ic_data_in_w      : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal ic_data_out_w     : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal ic_bus_en_w       : STD_LOGIC;
begin
    -- Address Decode
    cs_ie_w   <= '1' when (io_sel_i = '1' and addr_i = ADDR_IE)   else '0';
    cs_ifg_w  <= '1' when (io_sel_i = '1' and addr_i = ADDR_IFG)  else '0';
    cs_type_w <= '1' when (io_sel_i = '1' and addr_i = ADDR_TYPE) else '0';
    wr_ie_w   <= cs_ie_w  and MemWrite_i;
    wr_ifg_w  <= cs_ifg_w and MemWrite_i;
    ic_hit_o  <= cs_ie_w or cs_ifg_w or cs_type_w;

    -- Pack all interrupt source events into one vector
    events_w(IRQ_RX_BIT)   <= rx_event_i;
    events_w(IRQ_TX_BIT)   <= tx_event_i;
    events_w(IRQ_BT_BIT)   <= bt_event_i;
    events_w(IRQ_KEY1_BIT) <= key1_event_i;
    events_w(IRQ_KEY2_BIT) <= key2_event_i;
    events_w(IRQ_KEY3_BIT) <= key3_event_i;
    events_w(6) <= '0';
    events_w(7) <= '0';

    -- Interrupt Flag Register a source is pending only when:irq = 1 and IE=1 
    ifg_w <= irq_q and ie_q;

    -- Priority Encoder
    type_w <= TYPE_UART_RX when ifg_w(IRQ_RX_BIT)   = '1' else
              TYPE_UART_TX when ifg_w(IRQ_TX_BIT)   = '1' else
              TYPE_BT      when ifg_w(IRQ_BT_BIT)   = '1' else
              TYPE_KEY1    when ifg_w(IRQ_KEY1_BIT) = '1' else
              TYPE_KEY2    when ifg_w(IRQ_KEY2_BIT) = '1' else
              TYPE_KEY3    when ifg_w(IRQ_KEY3_BIT) = '1' else
              TYPE_RESET;

    -- Global interrupt request INTR is active only if at least one enabled interrupt is pending and the CPU global interrupt enable is active  
    intr_o <= '1' when (gie_i = '1' and ifg_w(5 downto 0) /= "000000") else '0';

    -- Interrupt Enable Register
    process(clk_i, rst_i)
    begin
        if rst_i = '1' then
            ie_q <= (others => '0');
        elsif rising_edge(clk_i) then
            if wr_ie_w = '1' then
                ie_q(5 downto 0) <= ic_data_in_w(5 downto 0); 
                ie_q(7 downto 6) <= "00"; 
            end if;
        end if;
    end process;

    -- Detect the falling edge of INTA starts the two cycle interrupt service protocol,The TYPE is saved here so that a change in IFG after the service begins cannot change the interrupt being serviced
    process(clk_i, rst_i)
    begin
        if rst_i = '1' then
            inta_d_q      <= '1';
            serv_type_q   <= (others => '0');
            serv_cycle1_q <= '0';
        elsif rising_edge(clk_i) then
            inta_d_q <= inta_i; -- Save previous value of INTA
            serv_cycle1_q <= '0'; -- Default
            if (inta_d_q = '1' and inta_i = '0') then  -- Falling edge
                if ifg_w(5 downto 0) /= "000000" then
                    serv_type_q <= type_w; -- Save which interrupt is being serviced
                    serv_cycle1_q <= '1';  -- Doing now the first cycle of interrupt protocol
                end if;
            end if;
        end if;
    end process;

    -- Update pending interrupt requests: latch new events, automatically clear serviced Timer/UART requests, and allow software to clear Pushbutton requests    
    process(clk_i, rst_i)
        variable next_irq_v : STD_LOGIC_VECTOR(7 downto 0);
    begin
        if rst_i = '1' then
            irq_q <= (others => '0');
        elsif rising_edge(clk_i) then
            next_irq_v := irq_q;
            -- Cycle 2 of interrupt service,serv_cycle1_q was high during the previous cycle, At this clock edge Cycle 2 begins (automatically clear the serviced Timer/UART interrupt request)
            if serv_cycle1_q = '1' then
                case serv_type_q is
                    when TYPE_UART_RX => next_irq_v(IRQ_RX_BIT) := '0';
                    when TYPE_UART_TX => next_irq_v(IRQ_TX_BIT) := '0';
                    when TYPE_BT      => next_irq_v(IRQ_BT_BIT) := '0';
                    when others       => null;    -- Pushbuttons are cleared by software
                end case;
            end if;
	    -- New interrupt events
	    for i in 0 to 5 loop
            	if events_w(i) = '1' then
                	next_irq_v(i) := '1';
            	end if;
            end loop;
            -- Software clear of IFG, A bit written as '0' clears the corresponding interrupt request
            if wr_ifg_w = '1' then
                for i in 0 to 5 loop
                    if ic_data_in_w(i) = '0' then
                        next_irq_v(i) := '0';
                    end if;
                end loop;
            end if;
            -- Reserved bits always stay zero
            next_irq_v(7 downto 6) := "00";
            irq_q <= next_irq_v;
        end if;
    end process;

    -- Data Bus output selection Priority: 1. During Cycle 1 of interrupt service, TYPE is placed on the Data Bus without using the Address Bus, 2. Otherwise, normal memory mapped reads of IE, IFG or TYPE
    ic_data_out_w <= (DATA_BUS_WIDTH-1 downto 8 => '0') & serv_type_q when serv_cycle1_q = '1' else
                     (DATA_BUS_WIDTH-1 downto 8 => '0') & ie_q        when cs_ie_w = '1'       else
                     (DATA_BUS_WIDTH-1 downto 8 => '0') & ifg_w       when cs_ifg_w = '1'      else
                     (DATA_BUS_WIDTH-1 downto 8 => '0') & type_w      when cs_type_w = '1'     else
                     (others => '0');

    -- Interrupt Controller drives the shared Data Bus:1. During Cycle 1 of an interrupt service 2. During a normal CPU read from IE, IFG or TYPE  
    ic_bus_en_w <= serv_cycle1_q or (MemRead_i and (cs_ie_w or cs_ifg_w or cs_type_w));


    -- Shared Bidirectional Data Bus
    IC_BIDIR : entity work.BidirPin
        generic map(
            width => DATA_BUS_WIDTH
        )
        port map(
            Dout  => ic_data_out_w,
            en    => ic_bus_en_w,
            Din   => ic_data_in_w,
            IOpin => data_bus_io
        );

end behave;
