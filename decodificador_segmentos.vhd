
library ieee;
use ieee.std_logic_1164.all;

entity decodificador_segmentos is
    port (
        valor_final : in  std_logic_vector(6 downto 0);  
        apagado     : in  std_logic;                     
        segmentos   : out std_logic_vector(6 downto 0)   
    );
end entity decodificador_segmentos;

architecture rtl of decodificador_segmentos is
begin

    proceso_decodificacion : process(valor_final, apagado)
    begin
        if apagado = '1' then
            segmentos <= "0000000";   
        else
            segmentos <= valor_final; 
        end if;
    end process proceso_decodificacion;

end architecture rtl;
