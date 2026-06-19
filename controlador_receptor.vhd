library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity controlador_receptor is
    port (
        clk         : in  std_logic;                        
        reset       : in  std_logic;                        
        data_in     : in  std_logic_vector(9 downto 0);    
        valido_in   : in  std_logic;                       
        listo_out   : out std_logic;                      
        hab_escritura : out std_logic;                      
        dir_escritura : out std_logic_vector(1 downto 0);  
        dato_ram      : out std_logic_vector(6 downto 0)  
    );
end entity controlador_receptor;

architecture rtl of controlador_receptor is
    type tipo_estado is (
        ESPERA,       
        PROCESAR,     
        ACTUALIZAR    
    );

    signal estado_actual  : tipo_estado := ESPERA;
    signal estado_proximo : tipo_estado;

    signal contador_transf : unsigned(2 downto 0) := (others => '0');

    signal campo_invert   : std_logic;
    signal campo_sel      : std_logic_vector(1 downto 0);
    signal campo_valor    : std_logic_vector(6 downto 0);
    signal valor_final    : std_logic_vector(6 downto 0);
    signal dato_capturado : std_logic_vector(9 downto 0) := (others => '0');

    
    signal hab_escritura_int : std_logic := '0';

begin
    campo_invert  <= dato_capturado(0);
    campo_sel     <= dato_capturado(2 downto 1);
    campo_valor   <= dato_capturado(9 downto 3);
    valor_final   <= not campo_valor when campo_invert = '1' else campo_valor;

    dir_escritura <= campo_sel;
    dato_ram      <= valor_final;
    hab_escritura <= hab_escritura_int;
    proceso_registro_estado : process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                estado_actual <= ESPERA;
            else
                estado_actual <= estado_proximo;
            end if;
        end if;
    end process proceso_registro_estado;
    proceso_combinacional : process(estado_actual, valido_in, contador_transf, reset)
    begin
        estado_proximo <= estado_actual;
        listo_out      <= '0';

        if reset = '1' then
            estado_proximo <= ESPERA;
            listo_out      <= '0';
        else
            case estado_actual is

                when ESPERA =>
                    listo_out <= '1';              
                    if valido_in = '1' then
                        estado_proximo <= PROCESAR;
                    end if;

                when PROCESAR =>
                    listo_out <= '0';
                    if contador_transf = 4 then
                        estado_proximo <= ACTUALIZAR;
                    else
                        estado_proximo <= ESPERA;
                    end if;

                when ACTUALIZAR =>
                    listo_out      <= '0';
                    estado_proximo <= ESPERA;

                when others =>
                    listo_out      <= '0';
                    estado_proximo <= ESPERA;

            end case;
        end if;
    end process proceso_combinacional;

    proceso_secuencial : process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                contador_transf  <= (others => '0');
                dato_capturado   <= (others => '0');
                hab_escritura_int <= '0';
            else
                hab_escritura_int <= '0';

                case estado_actual is

                    when ESPERA =>
                        if valido_in = '1' then
                            dato_capturado  <= data_in;
                            contador_transf <= contador_transf + 1;
                        end if;

                    when PROCESAR =>
                        hab_escritura_int <= '1';

                    when ACTUALIZAR =>
                        contador_transf <= (others => '0');

                    when others =>
                        null;

                end case;
            end if;
        end if;
    end process proceso_secuencial;

end architecture rtl;
