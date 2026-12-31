library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

entity GPIO_Output_Reg is
    generic(
        WIDTH         : integer := 8;                                   -- number of bits that the GPIO saves 
        DATA_BUS_WIDTH: integer := 32                                   -- data bus bits
    	);
    port(
        wrclk_i      : in  STD_LOGIC;                                   -- clock used to write the GPIO register
        rst_i        : in  STD_LOGIC;
        cs_i         : in  STD_LOGIC;                                   -- chip select (address match)
        MemWrite_i   : in  STD_LOGIC;
        data_wr_i    : in  STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0); -- the data BUS that comes from the CPU 
        -- Outputs
        port_o       : out STD_LOGIC_VECTOR(WIDTH-1 downto 0);          -- stored value sent to the output device
        data_rd_o    : out STD_LOGIC_VECTOR(DATA_BUS_WIDTH-1 downto 0)  -- stored value returned to the data bus when the cpu wants to read
    );
end GPIO_Output_Reg;

architecture behave of GPIO_Output_Reg is
    signal reg_q : STD_LOGIC_VECTOR(WIDTH-1 downto 0);
begin
    process(wrclk_i, rst_i)
    begin
        if rst_i = '1' then          -- reset the GPIO register
            reg_q <= (others => '0');
        elsif rising_edge(wrclk_i) then
            if (cs_i = '1' and MemWrite_i = '1') then   -- address belongs to this GPIO and CPU is writing
                reg_q <= data_wr_i(WIDTH-1 downto 0);   -- store the low WIDTH bits of the data bus (8 bits) 
            end if;
        end if;
    end process;

    port_o    <= reg_q;  --send the stored value to the output device
    data_rd_o <= (DATA_BUS_WIDTH-1 downto WIDTH => '0') & reg_q;  -- zero extend the stored value for read back (because the data bus is 32 bits)
end behave;
