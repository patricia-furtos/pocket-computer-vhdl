library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debouncer is
    Port (
        clk      : in std_logic;
        btn_in   : in std_logic;
        btn_out  : out std_logic
    );
end entity;

architecture Behavioral of debouncer is
    signal count        : unsigned(19 downto 0) := (others => '0');
    signal btn_sync     : std_logic := '0';
    signal btn_reg      : std_logic := '0';
    signal debounced    : std_logic := '0';
    signal prev_debounced : std_logic := '0';
begin
    process(clk)
    begin
        if rising_edge(clk) then
            btn_sync <= btn_in;
            if btn_sync = btn_reg then
                if count < 1000000 then
                    count <= count + 1;
                else
                    debounced <= btn_sync;
                end if;
            else
                count <= (others => '0');
                btn_reg <= btn_sync;
            end if;
            prev_debounced <= debounced;
            if debounced = '1' and prev_debounced = '0' then
                btn_out <= '1';
            else
                btn_out <= '0';
            end if;
        end if;
    end process;
end architecture;
