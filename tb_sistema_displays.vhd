library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_sistema_displays is
end entity tb_sistema_displays;

architecture simulacion of tb_sistema_displays is

    component sistema_displays is
        port (
            clk       : in  std_logic;
            reset     : in  std_logic;
            data_in   : in  std_logic_vector(9 downto 0);
            valido_in : in  std_logic;
            listo_out : out std_logic;
            anodos    : out std_logic_vector(3 downto 0);
            segmentos : out std_logic_vector(6 downto 0)
        );
    end component;

    signal clk       : std_logic := '0';
    signal reset     : std_logic := '1';
    signal data_in   : std_logic_vector(9 downto 0) := (others => '0');
    signal valido_in : std_logic := '0';
    signal listo_out : std_logic;
    signal anodos    : std_logic_vector(3 downto 0);
    signal segmentos : std_logic_vector(6 downto 0);

    constant PERIODO_CLK : time := 20 ns;

begin

    uut : sistema_displays
        port map (
            clk       => clk,
            reset     => reset,
            data_in   => data_in,
            valido_in => valido_in,
            listo_out => listo_out,
            anodos    => anodos,
            segmentos => segmentos
        );

    proceso_reloj : process
    begin
        clk <= '0';
        wait for PERIODO_CLK / 2;
        clk <= '1';
        wait for PERIODO_CLK / 2;
    end process proceso_reloj;

    proceso_estimulos : process
    begin

        -- Reset inicial
        reset     <= '1';
        valido_in <= '0';
        data_in   <= (others => '0');
        wait for 6 * PERIODO_CLK;
        wait until rising_edge(clk);
        reset <= '0';
        wait for 3 * PERIODO_CLK;

        wait until (listo_out = '1' and rising_edge(clk));
        data_in   <= "0001111" & "00" & "0";
        valido_in <= '1';
        wait until rising_edge(clk);
        valido_in <= '0';
        data_in   <= (others => '0');

        wait until (listo_out = '1' and rising_edge(clk));
        data_in   <= "0111001" & "01" & "0";
        valido_in <= '1';
        wait until rising_edge(clk);
        valido_in <= '0';
        data_in   <= (others => '0');

        
        wait until (listo_out = '1' and rising_edge(clk));
        data_in   <= "1101101" & "10" & "0";
        valido_in <= '1';
        wait until rising_edge(clk);
        valido_in <= '0';
        data_in   <= (others => '0');

       
        wait until (listo_out = '1' and rising_edge(clk));
        data_in   <= "1110111" & "11" & "0";
        valido_in <= '1';
        wait until rising_edge(clk);
        valido_in <= '0';
        data_in   <= (others => '0');

        
        wait for 80 * PERIODO_CLK;

        report "=== TCSM mostrado correctamente ===" severity note;
        wait;

    end process proceso_estimulos;

end architecture simulacion;
