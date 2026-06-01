library ieee;
use ieee.std_logic_1164.all;

entity TB_RISCV is
end TB_RISCV;

architecture TB of TB_RISCV is

component RISCV_Processor is
    port(
        clk   : in std_logic;
        reset : in std_logic);
end component;

signal clk   : std_logic := '0'; 
signal reset : std_logic := '1';  

begin
    uut: RISCV_Processor port map(clk, reset);

    clk <= not clk after 10 ns;

    process begin
        wait for 20 ns;
        reset <= '0';
        wait for 200 ns;
        wait;
    end process;

end TB;