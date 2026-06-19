library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity divisor_frecuencia is
    generic (
        G_DIVISOR : integer := 100000
    );
    port (
        clk         : in  std_logic;   
        reset       : in  std_logic;   
        pulso_hab   : out std_logic   
    );
end entity divisor_frecuencia;
architecture rtl of divisor_frecuencia is

    
    signal contador : integer range 0 to G_DIVISOR - 1 := 0;

begin
    proceso_contador : process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                contador  <= 0;
                pulso_hab <= '0';
            elsif contador = G_DIVISOR - 1 then
                contador  <= 0;
                pulso_hab <= '1';   
            else
                contador  <= contador + 1;
                pulso_hab <= '0';
            end if;
        end if;
    end process proceso_contador;

end architecture rtl;
