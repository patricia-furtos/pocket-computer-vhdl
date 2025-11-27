library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity calculator is
    port (
        clk           : in  std_logic;
        switches      : in  std_logic_vector(7 downto 0);
        Plus_btn      : in  std_logic;
        Sub_btn       : in  std_logic;
        Mul_btn       : in  std_logic;
        Div_btn       : in  std_logic;
        Equal_btn     : in  std_logic;
        Reset_sw      : in  std_logic;
        leds          : out std_logic_vector(7 downto 0);
        led_cout      : out std_logic;
        overflow_led  : out std_logic;
        seg           : out std_logic_vector(6 downto 0);
        an            : out std_logic_vector(3 downto 0)
    );
end entity;

architecture Behavioral of calculator is
    signal A, B, Sum, p, q       : std_logic_vector(7 downto 0) := (others=>'0');
    signal Cout                  : std_logic := '0';
    signal Sub, Mul, Div         : std_logic := '0';
    signal state                 : std_logic := '0'; -- 0=>A, 1=> B
    signal operation_selected    : std_logic := '0';
    signal db_plus, db_sub, db_mul, db_div, db_eq, db_rst : std_logic;
    signal overflow_flag         : std_logic;
    signal sign_out              : std_logic;
    signal Sum_abs               : std_logic_vector(7 downto 0);
    signal result_to_display     : std_logic_vector(7 downto 0);
    signal leds_out              : std_logic_vector(7 downto 0);
    signal display_value         : std_logic_vector(7 downto 0);
    signal digit_hund, digit_tens, digit_units : std_logic_vector(3 downto 0);
    signal refresh_counter       : unsigned(15 downto 0) := (others=>'0');
    signal mux_digit            : std_logic_vector(3 downto 0);
    signal an_sig               : std_logic_vector(3 downto 0);
    signal seg_inner            : std_logic_vector(6 downto 0);

    component debouncer
        port(clk    : in  std_logic;
             btn_in : in  std_logic;
             btn_out: out std_logic);
    end component;

    component sum_8b
        port(A    : in  std_logic_vector(7 downto 0);
             B    : in  std_logic_vector(7 downto 0);
             Sub  : in  std_logic;
             Sum  : out std_logic_vector(7 downto 0);
             Cout : out std_logic);
    end component;

    component produs
        port ( a,b : in std_logic_vector (7 downto 0);
               p   : out std_logic_vector (7 downto 0));
    end component;

    component divider
        port (a, b : in std_logic_vector(7 downto 0);
              p     : out std_logic_vector(7 downto 0));
    end component;

    component bin_to_bcd
        port(Bin_num : in  std_logic_vector(7 downto 0);
             Unit    : out std_logic_vector(3 downto 0);
             Decimal : out std_logic_vector(3 downto 0);
             Hundred : out std_logic_vector(3 downto 0));
    end component;

    component bin_to_7seg
        port(bin : in  std_logic_vector(3 downto 0);
             seg : out std_logic_vector(6 downto 0));
    end component;

begin
    --debouncere butoane
    UDB_RST : debouncer port map(clk, Reset_sw, db_rst);
    UDB_PLUS: debouncer port map(clk, Plus_btn,  db_plus);
    UDB_SUB : debouncer port map(clk, Sub_btn,   db_sub);
    UDB_MUL : debouncer port map(clk, Mul_btn,   db_mul);
    UDB_DIV : debouncer port map(clk, Div_btn,   db_div);
    UDB_EQ  : debouncer port map(clk, Equal_btn, db_eq);
    --selectie stare
    process(clk)
    begin
        if rising_edge(clk) then
            if db_rst = '1' then
                A     <= (others=>'0');
                B     <= (others=>'0');
                state <= '0';
                Sub   <= '0';
                Mul   <= '0';
                Div   <= '0';
                operation_selected <= '0';
            elsif db_plus = '1' then
                A     <= switches;
                state <= '1';
                Sub   <= '0';
                Mul   <= '0';
                Div   <= '0';
                operation_selected <= '1';
            elsif db_sub = '1' then
                A     <= switches;
                state <= '1';
                Sub   <= '1';
                Mul   <= '0';
                Div   <= '0';
                operation_selected <= '1';
            elsif db_mul = '1' then
                A     <= switches;
                state <= '1';
                Sub   <= '0';
                Mul   <= '1';
                Div   <= '0';
                operation_selected <= '1';
            elsif db_div = '1' then
                A     <= switches;
                state <= '1';
                Sub   <= '0';
                Mul   <= '0';
                Div   <= '1';
                operation_selected <= '1';
            elsif db_eq = '1' and state = '1' then
                B     <= switches;
                state <= '0';
                operation_selected <= '0';
            end if;
        end if;
    end process;

    --componente
    U_SUM: sum_8b port map(
        A    => A,
        B    => B,
        Sub  => Sub,
        Sum  => Sum,
        Cout => Cout
    );

    U_PROD: produs port map(
        a => A,
        b => B,
        p => p
    );

    U_DIV: divider port map(
        a => A,
        b => B,
        p => q
    );

    -- overflow
    overflow_flag <= '1' when (A(7)=B(7) and Sum(7)/=A(7)) and Mul='0' and Div='0' else '0';

    --semn
    sign_out <= Sum(7) when (Mul='0' and Div='0') 
                else p(7) when Mul='1' 
                else q(7);

    -- modulul sumei
    Sum_abs <= std_logic_vector(abs(signed(Sum)));

    -- rez final
    result_to_display <= p   when Mul='1' else
                         q   when Div='1' else
                         Sum_abs;

    -- rez pe leduri
    leds_out <= p   when Mul='1' else
                q   when Div='1' else
                Sum;

    -- arata pe A inainte sa fie introdus si B
    display_value <= A when (state = '1' and operation_selected = '1') else
                     result_to_display;

    leds <= leds_out;
    led_cout <= Cout;
    overflow_led <= overflow_flag;

    -- din binar in bcd
    U_B2BCD: bin_to_bcd port map(
        Bin_num => display_value,  
        Unit    => digit_units,
        Decimal => digit_tens,
        Hundred => digit_hund
    );

    -- ssd
    process(clk)
    begin
        if rising_edge(clk) then
            refresh_counter <= refresh_counter + 1;
            case refresh_counter(15 downto 14) is
                when "00" =>
                    mux_digit <= digit_hund;
                    an_sig <= "1011";  -- AN2
                when "01" =>
                    mux_digit <= digit_tens;
                    an_sig <= "1101";  -- AN1
                when "10" =>
                    mux_digit <= digit_units;
                    an_sig <= "1110";  -- AN0
                when others =>
                    mux_digit <= (others=>'0');
                    an_sig <= "0111";  -- AN3 (semn)
            end case;
        end if;
    end process;
    an <= an_sig;

    U_B2SEG: bin_to_7seg port map(bin=>mux_digit, seg=>seg_inner);

    -- semnul pe AN3
    seg <= seg_inner when an_sig /= "0111" else
           "0111111" when (sign_out='1' and state='0') else  
           "1000000"; -- 0

end architecture Behavioral;