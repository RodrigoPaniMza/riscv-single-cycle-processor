library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ALU_Control is
port(
	ALUOp: in std_logic_vector(1 downto 0);
	funct3: in std_logic_vector(2 downto 0);
	funct7: in std_logic;
	OpCodeALU: out std_logic_vector(3 downto 0));
end ALU_Control;
architecture behave of ALU_Control is
signal inst: std_logic_vector(5 downto 0);
	begin
	inst<=funct3&funct7&ALUOp;
	with inst select
	OpCodeALU<=
		   "0110" when "000110",--sub
		   "0001" when "110010",--or/ori
		   "0111" when "010010",--SLT/SLTI
		   "1100" when "100110",--NOR 
		   "0000" when "111010",--and/andi
		   "0010" when others;--add/addi
end behave;