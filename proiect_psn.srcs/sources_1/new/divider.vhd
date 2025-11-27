    library IEEE;
    use IEEE.STD_LOGIC_1164.ALL;
    use IEEE.NUMERIC_STD.ALL;
    
    entity divider is
        Port(
            a, b: in STD_LOGIC_VECTOR(7 downto 0);  -- numerele ce se vor imparti
            p: out STD_LOGIC_VECTOR(7 downto 0)    -- catul
        );
    end divider;
    
    architecture Behavioral of divider is
    begin
        process(a, b)
            variable a_unsigned   : UNSIGNED(7 downto 0);
            variable b_unsigned   : UNSIGNED(7 downto 0);
            variable cat          : UNSIGNED(7 downto 0);
            variable rest         : UNSIGNED(7 downto 0);
        begin
            a_unsigned := UNSIGNED(a);
            b_unsigned := UNSIGNED(b);
            rest := a_unsigned;
            cat := (others => '0');
    
            if b_unsigned /= 0 then
                for i in 0 to 7 loop  -- maxim 8 scaderi, câtul nu poate fi mai mare de 255
                    if rest >= b_unsigned then
                        rest := rest - b_unsigned;
                        cat := cat + 1;
                    end if;
                end loop;
            else
                cat := (others => '0');    -- împartirea la 0 , câtul 0
                rest := a_unsigned;       -- restul rmâne neschimbat
            end if;
    
            p <= STD_LOGIC_VECTOR(cat);
        end process;
    end Behavioral;
