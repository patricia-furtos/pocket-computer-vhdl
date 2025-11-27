library ieee;
use ieee.std_logic_1164.all;

entity sum_1b is
    port (
        A    : in  std_logic;  
        B    : in  std_logic;  
        Cin  : in  std_logic;  
        Sum  : out std_logic; 
        Cout : out std_logic   
    );
end entity sum_1b;

architecture Behavioral of sum_1b is
begin
    Sum  <= A xor B xor Cin;
    Cout <= (A and B) or (B and Cin) or (A and Cin);
end architecture Behavioral;
