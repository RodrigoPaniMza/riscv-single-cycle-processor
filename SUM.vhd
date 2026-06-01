library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sum is
	port(a,b: in std_logic_vector(31 downto 0);
		cin: in std_logic;
		r: out std_logic_vector(31 downto 0);
		overflow: out std_logic);
end sum;
architecture a of sum is
	signal carry31:std_logic_vector(31 downto 0);
	signal a31, b31, sum31: unsigned(31 downto 0); 
	signal a1, b1, sum1  : unsigned(1 downto 0);
	signal carry1: std_logic_vector(1 downto 0);

begin
	carry31<=(0=>cin,others=>'0');
	
	a31 <= '0' & unsigned(a(30 downto 0));
	b31 <= '0' & unsigned(b(30 downto 0));
	sum31 <= a31 + b31 + unsigned(carry31); --bit 32 carry/ bits 31-1 resultado

	carry1<='0'& sum31(31);
	a1 <= '0' & a(31);
	b1 <= '0' & b(31);
	sum1 <= a1 + b1 + unsigned(carry1); --bit 1 carry/bit 0 msb resultado s
	
	overflow <=std_logic(sum1(1)) xor std_logic(sum31(31));
	r<= std_logic(sum1(0)) & std_logic_vector(sum31(30 downto 0));
end a;
