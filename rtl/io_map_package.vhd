library IEEE;
use IEEE.STD_LOGIC_1164.all;

package io_map_package is

	-- the address bit that selects the I/O (SFR) region instead of the DTCM
	constant IO_REGION_BIT	: integer := 13;

	-- Memory mapped GPIO without interrupt capability
	constant ADDR_PORT_LEDR	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"000";	-- 0x2000
	constant ADDR_PORT_HEX0	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"004";	-- 0x2004
	constant ADDR_PORT_HEX1	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"005";	-- 0x2005
	constant ADDR_PORT_HEX2	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"008";	-- 0x2008
	constant ADDR_PORT_HEX3	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"009";	-- 0x2009
	constant ADDR_PORT_HEX4	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"00C";	-- 0x200C
	constant ADDR_PORT_HEX5	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"00D";	-- 0x200D
	constant ADDR_PORT_SW	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"010";	-- 0x2010

	-- Memory mapped peripherals with interrupt capability
	constant ADDR_PORT_PB	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"014";	-- 0x2014 KEY(3-1)
	constant ADDR_UTCL	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"018";	-- 0x2018 USART
	constant ADDR_RXBF	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"019";	-- 0x2019 USART
	constant ADDR_TXBF	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"01A";	-- 0x201A USART
	constant ADDR_BTCTL1	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"01C";	-- 0x201C Basic Timer
	constant ADDR_BTCTL2	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"01D";	-- 0x201D Basic Timer
	constant ADDR_BTCMPR0	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"020";	-- 0x2020 Basic Timer
	constant ADDR_BTCMPR1	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"024";	-- 0x2024 Basic Timer
	constant ADDR_BTCAPR	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"028";	-- 0x2028 Basic Timer
	constant ADDR_IE	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"02C";	-- 0x202C Interrupt Controller
	constant ADDR_IFG	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"02D";	-- 0x202D Interrupt Controller
	constant ADDR_TYPE	: STD_LOGIC_VECTOR(13 downto 0) := "10" & X"02E";	-- 0x202E Interrupt Controller

	-- IE / IFG register bit positions 
	constant IRQ_RX_BIT	: integer := 0;		-- UART receive, TYPE=0x08
	constant IRQ_TX_BIT	: integer := 1;		-- UART transmit, TYPE=0x0C
	constant IRQ_BT_BIT	: integer := 2;		-- Basic Timer, TYPE=0x10
	constant IRQ_KEY1_BIT	: integer := 3;		-- Pushbutton 1, TYPE=0x14
	constant IRQ_KEY2_BIT	: integer := 4;		-- Pushbutton 2, TYPE=0x18
	constant IRQ_KEY3_BIT	: integer := 5;		-- Pushbutton 3, TYPE=0x1C

	-- TYPE register contents (interrupt vector byte offsets in the DTCM)
	constant TYPE_RESET	: STD_LOGIC_VECTOR(7 downto 0) := X"00";
	constant TYPE_UART_ERR	: STD_LOGIC_VECTOR(7 downto 0) := X"04";
	constant TYPE_UART_RX	: STD_LOGIC_VECTOR(7 downto 0) := X"08";
	constant TYPE_UART_TX	: STD_LOGIC_VECTOR(7 downto 0) := X"0C";
	constant TYPE_BT	: STD_LOGIC_VECTOR(7 downto 0) := X"10";
	constant TYPE_KEY1	: STD_LOGIC_VECTOR(7 downto 0) := X"14";
	constant TYPE_KEY2	: STD_LOGIC_VECTOR(7 downto 0) := X"18";
	constant TYPE_KEY3	: STD_LOGIC_VECTOR(7 downto 0) := X"1C";

end io_map_package;
