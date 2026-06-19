library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity multiplexor_displays is
    port (
        clk              : in  std_logic;                      
        reset            : in  std_logic;                      
        pulso_hab        : in  std_logic;                      
        dir_lectura_ram  : out std_logic_vector(1 downto 0);  
        dato_ram_lectura : in  std_logic_vector(6 downto 0);  
        apagado          : in  std_logic;

        anodos           : out std_logic_vector(3 downto 0);  
        segmentos        : out std_logic_vector(6 downto 0)  
    );
end entity multiplexor_displays;

architecture rtl of multiplexor_displays is
    signal sel_display : unsigned(1 downto 0) := "00";

begin
    proceso_contador_mux : process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                sel_display <= "00";
            elsif pulso_hab = '1' then
                sel_display <= sel_display + 1;
            end if;
        end if;
    end process proceso_contador_mux;



    proceso_mux : process(sel_display, dato_ram_lectura, apagado)
    begin
        
        anodos          <= "1111";
        segmentos       <= "0000000";
        dir_lectura_ram <= std_logic_vector(sel_display);  

        if apagado = '0' then
            
            case sel_display is
                when "00" =>
                    anodos    <= "1110";           
                    segmentos <= dato_ram_lectura; 

                when "01" =>
                    anodos    <= "1101";           
                    segmentos <= dato_ram_lectura; 

                when "10" =>
                    anodos    <= "1011";           
                    segmentos <= dato_ram_lectura; 

                when "11" =>
                    anodos    <= "0111";           
                    segmentos <= dato_ram_lectura; 

                when others =>
                    anodos    <= "1111";
                    segmentos <= "0000000";
            end case;
        end if;
    end process proceso_mux;

end architecture rtl;
