library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ram_displays is
    port (
        clk           : in  std_logic;                      
        reset         : in  std_logic;                      
        hab_escritura : in  std_logic;                      
        dir_escritura : in  std_logic_vector(1 downto 0);  
        dato_entrada  : in  std_logic_vector(6 downto 0);  

        dir_lectura   : in  std_logic_vector(1 downto 0);  
        dato_salida   : out std_logic_vector(6 downto 0)   
    );
end entity ram_displays;

architecture rtl of ram_displays is

    type tipo_memoria is array (0 to 3) of std_logic_vector(6 downto 0);

    signal memoria : tipo_memoria := (others => (others => '0'));

begin
    proceso_escritura : process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                memoria(0) <= (others => '0');
                memoria(1) <= (others => '0');
                memoria(2) <= (others => '0');
                memoria(3) <= (others => '0');

            elsif hab_escritura = '1' then
                
                memoria(to_integer(unsigned(dir_escritura))) <= dato_entrada;
            end if;
        end if;
    end process proceso_escritura;
    dato_salida <= memoria(to_integer(unsigned(dir_lectura)));

end architecture rtl;
