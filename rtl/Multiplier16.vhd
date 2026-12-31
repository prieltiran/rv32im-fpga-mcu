library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Multiplier16 is
    port (
        A_i   : in  STD_LOGIC_VECTOR(15 downto 0);
        B_i   : in  STD_LOGIC_VECTOR(15 downto 0);
        Res_o : out STD_LOGIC_VECTOR(31 downto 0)
    );
end Multiplier16;

architecture behave of Multiplier16 is

    signal A_low, A_high : STD_LOGIC_VECTOR(7 downto 0);
    signal B_low, B_high : STD_LOGIC_VECTOR(7 downto 0);

    signal P0, P1, P2, P3 : STD_LOGIC_VECTOR(15 downto 0);
    signal M              : STD_LOGIC_VECTOR(16 downto 0);

begin

    A_low  <= A_i(7 downto 0);
    A_high <= A_i(15 downto 8);

    B_low  <= B_i(7 downto 0);
    B_high <= B_i(15 downto 8);

    P0 <= A_low  * B_low;
    P1 <= A_low  * B_high;
    P2 <= A_high * B_low;
    P3 <= A_high * B_high;

    M <= ('0' & P1) + ('0' & P2);

    Res_o <= ("0000000000000000" & P0) + ("0000000" & M & "00000000") + (P3 & "0000000000000000");

end behave;