library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sign_extend is
	port(
	imm_in: in std_logic_vector(11 downto 0);
	imm_out:out std_logic_vector(31 downto 0));
end sign_extend;

architecture RTL of sign_extend is
signal sign: std_logic_vector(19 downto 0);
begin
	sign<=(others=>imm_in(11));
	imm_out<=sign&imm_in;
end RTL;