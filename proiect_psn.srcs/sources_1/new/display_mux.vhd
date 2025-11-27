library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity display_mux is
    port (
        clk      : in std_logic;
        bcd2     : in std_logic_vector(3 downto 0);
        bcd1     : in std_logic_vector(3 downto 0);
        bcd0     : in std_logic_vector(3 downto 0);
        seg      : out std_logic_vector(6 downto 0);
        an       : out std_logic_vector(3 downto 0)
    );
end entity;

architecture Behavioral of display_mux is
    signal digit_sel : std_logic_vector(1 downto 0) := "00";
    signal digit     : std_logic_vector(3 downto 0);
    component bin_to_7seg
        port (
            bin : in std_logic_vector(3 downto 0);
            seg : out std_logic_vector(6 downto 0)
        );
    end component;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            digit_sel <= std_logic_vector(unsigned(digit_sel) + 1);
        end if;
    end process;

    with digit_sel select
        digit <= bcd0 when "00",
                 bcd1 when "01",
                 bcd2 when "10",
                 "0000" when others;

    with digit_sel select
        an <= "1110" when "00", -- an[0]
              "1101" when "01", -- an[1]
              "1011" when "10", -- an[2]
              "1111" when others;

    U_seg_inst : bin_to_7seg port map (
        bin => digit,
        seg => seg
    );
end architecture;
