library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ROM is
	port(
	adr: in std_logic_vector(3 downto 0);
	ins: out std_logic_vector(31 downto 0));
end ROM;

architecture memory of ROM is
begin
with adr select
	ins<=x"00500093" when x"1",-- addi x1, x0, 5
	x"00300113" when x"2",-- addi x2, x0, 3
	x"002081B3" when x"3",-- add  x3, x1, x2
	x"00302023" when x"4",-- sw   x3, 0(x0)
	x"00002203" when x"5",-- lw   x4, 0(x0)
	x"00000000" when others;
end memory;