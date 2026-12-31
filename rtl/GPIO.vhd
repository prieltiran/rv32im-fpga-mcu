library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;
use work.io_map_package.all;

entity GPIO is
    generic(
        DATA_BUS_WIDTH : integer := 32  -- CPU data bus width
    );
    port(
        wrclk_i    : in  STD_LOGIC;
        rst_i      : in  STD_LOGIC;
        io_sel_i   : in  STD_LOGIC;     -- '1' when the address is in the I/O region
        addr_i     : in  STD_LOGIC_VECTOR(13 downto 0);  -- full byte address from the CPU
        MemWrite_i : in  STD_LOGIC;
        MemRead_i  : in  STD_LOGIC;
        -- physical pins
        SW_i       : in  STD_LOGIC_VECTOR(7 downto 0);   -- SW0 to SW7
        LEDR_o     : out STD_LOGIC_VECTOR(7 downto 0);   -- LEDR0 to LEDR7
        HEX0_o     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX1_o     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX2_o     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX3_o     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX4_o     : out STD_LOGIC_VECTOR(6 downto 0);
        HEX5_o     : out STD_LOGIC_VECTOR(6 downto 0);
        -- bus read back
        gpio_hit_o : out STD_LOGIC;  -- '1' when the current address belongs to a GPIO device
        data_bus_io: inout STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)  -- Bidirectional Data BUS
    );
end GPIO;

architecture structure of GPIO is

    component GPIO_Output_Reg is
        generic( WIDTH : integer := 8; DATA_BUS_WIDTH : integer := 32 );
        port(
            wrclk_i    : in  STD_LOGIC;
            rst_i      : in  STD_LOGIC;
            cs_i       : in  STD_LOGIC;
            MemWrite_i : in  STD_LOGIC;
            data_wr_i  : in  STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
            port_o     : out STD_LOGIC_VECTOR(WIDTH-1 downto 0);
            data_rd_o  : out STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)
        );
    end component;

    component hex7seg is
        port( digit_i : in STD_LOGIC_VECTOR(3 downto 0);
              seg_o   : out STD_LOGIC_VECTOR(6 downto 0));
    end component;

    -- chip selects
    signal cs_ledr, cs_hex0, cs_hex1, cs_hex2, cs_hex3, cs_hex4, cs_hex5, cs_sw : STD_LOGIC;
    -- Stored values of the GPIO output registers
    signal ledr_q : STD_LOGIC_VECTOR(7 downto 0);
    signal hex0_q, hex1_q, hex2_q, hex3_q, hex4_q, hex5_q : STD_LOGIC_VECTOR(7 downto 0);
    -- 32 bit read back value from each GPIO 
    signal rd_ledr, rd_hex0, rd_hex1, rd_hex2, rd_hex3, rd_hex4, rd_hex5, rd_sw : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal gpio_data_in_w  : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal gpio_data_out_w : STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0);
    signal gpio_bus_en_w   : STD_LOGIC;
    signal gpio_hit_w 	   : STD_LOGIC;

begin
    -- Address decoder 
    cs_ledr <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_LEDR) else '0';
    cs_hex0 <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_HEX0) else '0';
    cs_hex1 <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_HEX1) else '0';
    cs_hex2 <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_HEX2) else '0';
    cs_hex3 <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_HEX3) else '0';
    cs_hex4 <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_HEX4) else '0';
    cs_hex5 <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_HEX5) else '0';
    cs_sw   <= '1' when (io_sel_i = '1' and addr_i = ADDR_PORT_SW)   else '0';

    -- Output registers (DFF)
    LEDR : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_ledr, MemWrite_i, gpio_data_in_w, ledr_q, rd_ledr);
    HEX0 : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_hex0, MemWrite_i, gpio_data_in_w, hex0_q, rd_hex0);
    HEX1 : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_hex1, MemWrite_i, gpio_data_in_w, hex1_q, rd_hex1);
    HEX2 : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_hex2, MemWrite_i, gpio_data_in_w, hex2_q, rd_hex2);
    HEX3 : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_hex3, MemWrite_i, gpio_data_in_w, hex3_q, rd_hex3);
    HEX4 : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_hex4, MemWrite_i, gpio_data_in_w, hex4_q, rd_hex4);
    HEX5 : GPIO_Output_Reg generic map(WIDTH => 8, DATA_BUS_WIDTH => DATA_BUS_WIDTH)
        port map(wrclk_i, rst_i, cs_hex5, MemWrite_i, gpio_data_in_w, hex5_q, rd_hex5);

    LEDR_o <= ledr_q;   -- connect the stored value directly to the LEDs

    -- 7 segment encoders (low nibble of each HEX port register)
    E_HEX0 : hex7seg port map(hex0_q(3 downto 0), HEX0_o);
    E_HEX1 : hex7seg port map(hex1_q(3 downto 0), HEX1_o);
    E_HEX2 : hex7seg port map(hex2_q(3 downto 0), HEX2_o);
    E_HEX3 : hex7seg port map(hex3_q(3 downto 0), HEX3_o);
    E_HEX4 : hex7seg port map(hex4_q(3 downto 0), HEX4_o);
    E_HEX5 : hex7seg port map(hex5_q(3 downto 0), HEX5_o);

    -- return the current switch value as a 32 bit word (zero extention)
    rd_sw <= (DATA_BUS_WIDTH-1 downto 8 => '0') & SW_i;

    -- '1' when the current address matches one of the GPIO registers
    gpio_hit_w <= cs_ledr or cs_hex0 or cs_hex1 or cs_hex2 or cs_hex3 or cs_hex4 or cs_hex5 or cs_sw;
    gpio_hit_o <= gpio_hit_w;


    -- Return data only during a GPIO read operation
    gpio_data_out_w <= rd_ledr when cs_ledr = '1' else
                       rd_hex0 when cs_hex0 = '1' else
                       rd_hex1 when cs_hex1 = '1' else
                       rd_hex2 when cs_hex2 = '1' else
                       rd_hex3 when cs_hex3 = '1' else
                       rd_hex4 when cs_hex4 = '1' else
                       rd_hex5 when cs_hex5 = '1' else
                       rd_sw   when cs_sw   = '1' else
                       (others => '0');
    gpio_bus_en_w <= MemRead_i AND gpio_hit_w;

    GPIO_BIDIR : entity work.BidirPin
    generic map(
    	width => DATA_BUS_WIDTH
	)
    port map(
    	Dout  => gpio_data_out_w,
    	en    => gpio_bus_en_w,
    	Din   => gpio_data_in_w,
    	IOpin => data_bus_io
	);

end structure;
