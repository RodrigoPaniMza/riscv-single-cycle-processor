library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RF is
port(
	clk: in std_logic;
	we3: in std_logic;
	a1,a2,a3: in std_logic_vector(4 downto 0);
	wd3: in std_logic_vector(31 downto 0);
	rd1,rd2: out std_logic_vector(31  downto 0));
end RF;

architecture behave of RF is
type regtype is array (31 downto 0) of std_logic_vector(31 downto 0);
signal mem: regtype;
begin
process(clk) begin
	if rising_edge(clk) then 
		if we3 = '1' then
			mem(to_integer(unsigned(a3))) <= wd3;
		end if;
	end if;
end process;

process (a1, a2) begin
	if(to_integer(unsigned(a1)) = 0) then
		rd1 <= X"00000000";
	else
		rd1 <= mem(to_integer(unsigned(a1)));
	end if;
	if (to_integer(unsigned(a2)) = 0) then
		rd2 <= X"00000000";
	else
		rd2 <= mem(to_integer(unsigned(a2)));
	end if;
end process;
end behave;