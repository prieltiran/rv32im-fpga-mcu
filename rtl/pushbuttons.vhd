library IEEE;
use IEEE.STD_LOGIC_1164.all;
use work.io_map_package.all;

entity pushbuttons is
    generic( DATA_BUS_WIDTH : integer := 32 );
    port(
        clk_i        : in  STD_LOGIC;
        rst_i        : in  STD_LOGIC;
        key1_i       : in  STD_LOGIC;    -- board pushbuttons active low, already debounced
        key2_i       : in  STD_LOGIC;
        key3_i       : in  STD_LOGIC;
        io_sel_i     : in  STD_LOGIC;
        addr_i       : in  STD_LOGIC_VECTOR(13 downto 0);
        MemRead_i    : in  STD_LOGIC;
        key1_event_o : out STD_LOGIC;  -- interrupt events rising edge on button release
        key2_event_o : out STD_LOGIC;
        key3_event_o : out STD_LOGIC;
        pb_hit_o     : out STD_LOGIC;
        data_bus_io  : inout STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)  -- Bidirectional Data Bus

    );
end pushbuttons;

architecture behavior of pushbuttons is
    signal k1_d, k2_d, k3_d  : STD_LOGIC := '1';   -- save previous data
    signal pb_val_w          : STD_LOGIC_VECTOR(2 downto 0);
    signal pb_data_out_w     : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal pb_data_in_w      : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal cs_pb_w           : STD_LOGIC;
    signal pb_bus_en_w       : STD_LOGIC;
begin
    cs_pb_w   <= '1' when (io_sel_i='1' and addr_i=ADDR_PORT_PB) else '0';

    process(clk_i, rst_i) begin
        if rst_i='1' then
	    k1_d<='1';
            k2_d<='1'; 
            k3_d<='1';
        elsif rising_edge(clk_i) then
            k1_d<=key1_i; 
	    k2_d<=key2_i; 
	    k3_d<=key3_i;
        end if;
    end process;

    -- Interrupt event on button release 0 to 1
    key1_event_o <= (not k1_d) and key1_i;  
    key2_event_o <= (not k2_d) and key2_i;
    key3_event_o <= (not k3_d) and key3_i;

    pb_val_w    <= key3_i & key2_i & key1_i;  -- PORT_PB value
    pb_hit_o  <= cs_pb_w;
    pb_data_out_w <= (DATA_BUS_WIDTH-1 downto 3 => '0') & pb_val_w;  -- zero extend PORT_PB to the 32 bit Data Bus
    pb_bus_en_w <= MemRead_i and cs_pb_w;

    PB_BIDIR : entity work.BidirPin
    generic map(
        width => DATA_BUS_WIDTH
    )
    port map(
        Dout  => pb_data_out_w,
        en    => pb_bus_en_w,
        Din   => pb_data_in_w,
        IOpin => data_bus_io
    );

end behavior;
