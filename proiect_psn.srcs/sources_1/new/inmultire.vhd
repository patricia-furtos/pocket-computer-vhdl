    library IEEE;
    use IEEE.STD_LOGIC_1164.ALL;
    use IEEE.STD_LOGIC_UNSIGNED.ALL;
    use IEEE.NUMERIC_STD.ALL;
    
    entity produs is
        Port ( a,b : in STD_LOGIC_VECTOR (7 downto 0);
               p : out STD_LOGIC_VECTOR (7 downto 0));
    end produs;
    
    architecture Behavioral of produs is
    
    begin
        process(a,b)
        variable inmul_aux: UNSIGNED(7 downto 0);
        variable b_shiftat: UNSIGNED(7 downto 0);
        begin 
        inmul_aux := (others=> '0');
         
        for i in 0 to 7 loop
            if a(i)='1' then
                b_shiftat := unsigned(b) sll i;
                inmul_aux := inmul_aux + b_shiftat;
            end if;
        end loop;
        p <= STD_LOGIC_VECTOR(inmul_aux);
        end process;
    end Behavioral;
