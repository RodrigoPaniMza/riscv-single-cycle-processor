library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity control is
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
end control;

architecture behave of control is
begin
    with opcode select
        branch <= '0' when "0110011", -- R-type
                  '0' when "0000011", -- Load
                  '0' when "0100011", -- Store
                  '0' when "0010011", -- Innmediata
                  '0' when others;
    with opcode select
        MemRead <= '0' when "0110011", -- R-type
                   '1' when "0000011", -- Load
                   '0' when "0100011", -- Store
                   '0' when "0010011", -- Innmediata
                   '0' when others;
    with opcode select
        MemtoReg <= '0' when "0110011", -- R-type
                    '1' when "0000011", -- Load
                    '0' when "0100011", -- Store
                    '0' when "0010011", -- Innmediata
                    '0' when others;
    with opcode select
        ALUOp <= "10" when "0110011", -- R-type
                    "00" when "0000011", -- Load
                    "00" when "0100011", -- Store
                    "10" when "0010011", -- Innmediata
                    "00" when others;
    with opcode select
        MemWrite <= '0' when "0110011", -- R-type
                    '0' when "0000011", -- Load
                    '1' when "0100011", -- Store
                    '0' when "0010011", -- Innmediata
                    '0' when others;
    with opcode select
        ALUSrc <= '0' when "0110011", -- R-type
                    '1' when "0000011", -- Load
                    '1' when "0100011", -- Store
                    '1' when "0010011", -- Innmediata
                    '0' when others;
    with opcode select
        RegWrite <= '1' when "0110011", -- R-type
                    '1' when "0000011", -- Load
                    '0' when "0100011", -- Store
                    '1' when "0010011", -- Innmediata
                    '0' when others;
end behave;
