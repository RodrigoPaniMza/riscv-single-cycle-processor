library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RISCV_Processor is
    port(
        clk      : in  std_logic;
        reset    : in  std_logic);
end RISCV_Processor;

architecture cpu of RISCV_Processor is
component PC is
    port(
        clk      : in  std_logic;
        reset    : in  std_logic;
        pc_src   : in  std_logic;
        pc_branch: in  std_logic_vector(3 downto 0);
        pc_out   : out std_logic_vector(3 downto 0));
end component;

component ROM is
	port(
	adr: in std_logic_vector(3 downto 0);
	ins: out std_logic_vector(31 downto 0));
end component;

component RF is
port(
	clk: in std_logic;
	we3: in std_logic;
	a1,a2,a3: in std_logic_vector(4 downto 0);
	wd3: in std_logic_vector(31 downto 0);
	rd1,rd2: out std_logic_vector(31  downto 0));
end component;

component ALU32 is
	port(a,b: in std_logic_vector(31 downto 0);
		opcode: in std_logic_vector(3 downto 0);
		s: out std_logic_vector(31 downto 0);
		overflow: out std_logic;
		zero: out std_logic);
end component;

component RAM is
	port(
	clk: in std_logic;
	we:  in std_logic;
	adr: in std_logic_vector(3 downto 0);
	din: in std_logic_vector(31 downto 0);
	dout:out std_logic_vector(31 downto 0));
end component;

component sign_extend is
	port(
	imm_in: in std_logic_vector(11 downto 0);
	imm_out:out std_logic_vector(31 downto 0));
end component;

component control is
    port(
        opcode: in std_logic_vector(6 downto 0);
        branch: out std_logic;
        MemRead: out std_logic;
        MemtoReg: out std_logic;
        ALUOp: out std_logic_vector(1 downto 0);
        MemWrite: out std_logic;
        ALUSrc: out std_logic;
        RegWrite: out std_logic
    );
end component;

component ALU_Control is
port(
	ALUOp: in std_logic_vector(1 downto 0);
	funct3: in std_logic_vector(2 downto 0);
	funct7: in std_logic;
	OpCodeALU: out std_logic_vector(3 downto 0));
end component;

signal branch,cntrl_Branch,zero,MemRead,MemtoReg,MemWrite,ALUSrc,RegWrite,overflow: std_logic;
signal ALUOp: std_logic_vector(1 downto 0);
signal adr_branch,adr_rom,opcodeALU: std_logic_vector(3 downto 0);
signal imm_in: std_logic_vector(11 downto 0);
signal instruction,memtoreg_data,read_data1,read_data2,alusrc2,imm32,alu_out,ram_out: std_logic_vector(31 downto 0);
begin
adr_branch<="0000";--existe para escalar el diseno
branch<=zero and cntrl_Branch;
--mux alu src
with ALUSrc select
	ALUsrc2<=imm32 when '1',
	         read_data2 when others;
--mux extension de signo
with instruction(5) select
	imm_in<=instruction(31 downto 25)&instruction(11 downto 7) when '1',
		instruction (31 downto 20) when others;
--mux write reg
with memtoReg select
	memtoreg_data<=ram_out when '1',
		alu_out when others;
PC1: pc port map (clk,reset,branch,adr_branch,adr_rom);
ROM1: rom port map (adr_rom,instruction);

cntrl: control port map(instruction(6 downto 0),cntrl_branch,memread,memtoreg,ALUOp,memwrite,ALUSrc,regwrite);
cntrlALU: alu_control port map (ALUOp,instruction(14 downto 12),instruction(30),opcodeALU);
sign: sign_extend port map(imm_in,imm32);
RF1: RF port map (clk,regwrite,instruction(19 downto 15),instruction(24 downto 20),instruction(11 downto 7),memtoreg_data,read_data1,read_data2);
ALU: alu32 port map(read_data1,ALUsrc2,opcodeALU,alu_out,overflow,zero);
RAM1: RAM port map(clk, MemWrite,alu_out(3 downto 0),read_data2,ram_out);
end cpu;
