library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity PC is
    port(
        clk      : in  std_logic;
        reset    : in  std_logic;
        pc_src   : in  std_logic;
        pc_branch: in  std_logic_vector(3 downto 0);
        pc_out   : out std_logic_vector(3 downto 0));
end PC;

architecture behave of PC is
    signal pc_reg : std_logic_vector(3 downto 0);
begin
    process(clk, reset) begin
        if reset = '1' then
            pc_reg <= "0000";
        elsif rising_edge(clk) then
            if pc_src = '1' then
                pc_reg <= pc_branch;
            else
                pc_reg <= std_logic_vector(unsigned(pc_reg) + 1);
            end if;
        end if;
    end process;

    pc_out <= pc_reg;
end behave;