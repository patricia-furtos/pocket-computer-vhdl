library ieee;
use ieee.std_logic_1164.all;

entity sum_8b is
    port (
        A    : in  std_logic_vector(7 downto 0);
        B    : in  std_logic_vector(7 downto 0);
        Sub  : in  std_logic;  -- 0 => adunare, 1 => scadere
        Sum  : out std_logic_vector(7 downto 0);
        Cout : out std_logic
    );
end entity;

architecture Structural of sum_8b is
    component sum_1b
        port (
            A    : in  std_logic;
            B    : in  std_logic;
            Cin  : in  std_logic;
            Sum  : out std_logic;
            Cout : out std_logic
        );
    end component;

    signal c : std_logic_vector(7 downto 0);
    signal B_xor_Sub : std_logic_vector(7 downto 0);
begin
    -- complement fata de 2
    B_xor_Sub <= B xor (Sub & Sub & Sub & Sub & Sub & Sub & Sub & Sub);
    U0: sum_1b port map(A => A(0), B => B_xor_Sub(0), Cin => Sub,    Sum => Sum(0), Cout => c(0));
    U1: sum_1b port map(A => A(1), B => B_xor_Sub(1), Cin => c(0),   Sum => Sum(1), Cout => c(1));
    U2: sum_1b port map(A => A(2), B => B_xor_Sub(2), Cin => c(1),   Sum => Sum(2), Cout => c(2));
    U3: sum_1b port map(A => A(3), B => B_xor_Sub(3), Cin => c(2),   Sum => Sum(3), Cout => c(3));
    U4: sum_1b port map(A => A(4), B => B_xor_Sub(4), Cin => c(3),   Sum => Sum(4), Cout => c(4));
    U5: sum_1b port map(A => A(5), B => B_xor_Sub(5), Cin => c(4),   Sum => Sum(5), Cout => c(5));
    U6: sum_1b port map(A => A(6), B => B_xor_Sub(6), Cin => c(5),   Sum => Sum(6), Cout => c(6));
    U7: sum_1b port map(A => A(7), B => B_xor_Sub(7), Cin => c(6),   Sum => Sum(7), Cout => c(7));

    Cout <= c(7);
end architecture;
