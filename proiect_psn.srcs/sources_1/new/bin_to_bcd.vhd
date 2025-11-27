library ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;
USE ieee.std_logic_arith.ALL;

ENTITY bin_to_bcd IS
    PORT (
        Bin_num : in  std_logic_vector(7 downto 0);
        Unit    : out std_logic_vector(3 downto 0);
        Decimal : out std_logic_vector(3 downto 0);
        Hundred : out std_logic_vector(3 downto 0)
    );
END bin_to_bcd;

ARCHITECTURE Behavioral OF bin_to_bcd IS
BEGIN

    process(Bin_num)
        variable num_int, zeci_int : integer := 0;
        variable u, z, s : integer range 0 to 9 := 0;
    begin
        num_int := conv_integer(Bin_num);
        --sute,zeci,unitati
        s := num_int / 100;
        zeci_int := num_int rem 100;
        z := zeci_int / 10;
        u := zeci_int rem 10;
        case u is
            when 0 => Unit <= x"0";
            when 1 => Unit <= x"1";
            when 2 => Unit <= x"2";
            when 3 => Unit <= x"3";
            when 4 => Unit <= x"4";
            when 5 => Unit <= x"5";
            when 6 => Unit <= x"6";
            when 7 => Unit <= x"7";
            when 8 => Unit <= x"8";
            when 9 => Unit <= x"9";
            when others => Unit <= x"F";
        end case;

        case z is
            when 0 => Decimal <= x"0";
            when 1 => Decimal <= x"1";
            when 2 => Decimal <= x"2";
            when 3 => Decimal <= x"3";
            when 4 => Decimal <= x"4";
            when 5 => Decimal <= x"5";
            when 6 => Decimal <= x"6";
            when 7 => Decimal <= x"7";
            when 8 => Decimal <= x"8";
            when 9 => Decimal <= x"9";
            when others => Decimal <= x"F";
        end case;

        case s is
            when 0 => Hundred <= x"0";
            when 1 => Hundred <= x"1";
            when 2 => Hundred <= x"2";
            when 3 => Hundred <= x"3";
            when 4 => Hundred <= x"4";
            when 5 => Hundred <= x"5";
            when 6 => Hundred <= x"6";
            when 7 => Hundred <= x"7";
            when 8 => Hundred <= x"8";
            when 9 => Hundred <= x"9";
            when others => Hundred <= x"F";
        end case;
    end process;

END Behavioral;
