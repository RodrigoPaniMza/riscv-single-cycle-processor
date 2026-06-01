library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU32 is
	port(a,b: in std_logic_vector(31 downto 0);
		opcode: in std_logic_vector(3 downto 0);
		s: out std_logic_vector(31 downto 0);
		overflow: out std_logic;
		zero: out std_logic);
end ALU32;
architecture RLT of ALU32 is
COMPONENT sum is
	port(a,b: in std_logic_vector(31 downto 0);
		cin: in std_logic;
		r: out std_logic_vector(31 downto 0);
		overflow: out std_logic);
end component;
signal inva,invb: std_logic;
signal opA, opB, resultado, SLT: std_logic_vector(31 downto 0);
signal sel: std_logic_vector(1 downto 0);
begin
inva<=opcode(3);
invb<=opcode(2);

with inva select
opA<=a when '0',
	not(a) when others;

with invb select
opB<=b when '0',
	not(b) when others;

u1: sum port map (opA,opB,invb,resultado,overflow);
zero<=not(resultado(31)or
	resultado(30)or
	resultado(29)or
	resultado(28)or
	resultado(27)or
	resultado(26)or
	resultado(25)or
	resultado(24)or
	resultado(23)or
	resultado(22)or
	resultado(21)or
	resultado(20)or
	resultado(19)or
	resultado(18)or
	resultado(17)or
	resultado(16)or
	resultado(15)or
	resultado(14)or
	resultado(13)or
	resultado(12)or
	resultado(11)or
	resultado(10)or
	resultado(9)or
	resultado(8)or
	resultado(7)or
	resultado(6)or
	resultado(5)or
	resultado(4)or
	resultado(3)or
	resultado(2)or
	resultado(1)or
	resultado(0));
SLT<=(0=>resultado(31),others=>'0');
with opcode select
	s<= opA and opB when "0000"|"1100",
	opA or opB when "0001",
	resultado when "0010"|"0110",
	SLT when "0111",
	(others=>'0') when others; 
end RLT;