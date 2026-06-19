
library ieee;
use ieee.std_logic_1164.all;

entity sistema_displays is
    port (
        clk         : in  std_logic;                       
        reset       : in  std_logic;                       

        data_in     : in  std_logic_vector(9 downto 0);   
        valido_in   : in  std_logic;                      
        listo_out   : out std_logic;                      

        anodos      : out std_logic_vector(3 downto 0);   
        segmentos   : out std_logic_vector(6 downto 0)    
    );
end entity sistema_displays;

architecture estructural of sistema_displays is
    component divisor_frecuencia is
        generic (G_DIVISOR : integer := 50000);
        port (
            clk       : in  std_logic;
            reset     : in  std_logic;
            pulso_hab : out std_logic
        );
    end component;

    component controlador_receptor is
        port (
            clk           : in  std_logic;
            reset         : in  std_logic;
            data_in       : in  std_logic_vector(9 downto 0);
            valido_in     : in  std_logic;
            listo_out     : out std_logic;
            hab_escritura : out std_logic;
            dir_escritura : out std_logic_vector(1 downto 0);
            dato_ram      : out std_logic_vector(6 downto 0)
        );
    end component;

    component ram_displays is
        port (
            clk           : in  std_logic;
            reset         : in  std_logic;
            hab_escritura : in  std_logic;
            dir_escritura : in  std_logic_vector(1 downto 0);
            dato_entrada  : in  std_logic_vector(6 downto 0);
            dir_lectura   : in  std_logic_vector(1 downto 0);
            dato_salida   : out std_logic_vector(6 downto 0)
        );
    end component;

    component multiplexor_displays is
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
    end component;

    -- 

    
    signal pulso_hab : std_logic;


    signal hab_escritura  : std_logic;
    signal dir_escritura  : std_logic_vector(1 downto 0);
    signal dato_a_ram     : std_logic_vector(6 downto 0);

   
    signal dir_lectura_ram  : std_logic_vector(1 downto 0);
    signal dato_desde_ram   : std_logic_vector(6 downto 0);

begin

    inst_divisor : divisor_frecuencia
        generic map (G_DIVISOR => 4)   
        port map (
            clk       => clk,
            reset     => reset,
            pulso_hab => pulso_hab
        );


    inst_controlador : controlador_receptor
        port map (
            clk           => clk,
            reset         => reset,
            data_in       => data_in,
            valido_in     => valido_in,
            listo_out     => listo_out,
            hab_escritura => hab_escritura,
            dir_escritura => dir_escritura,
            dato_ram      => dato_a_ram
        );


    inst_ram : ram_displays
        port map (
            clk           => clk,
            reset         => reset,
         
            hab_escritura => hab_escritura,
            dir_escritura => dir_escritura,
            dato_entrada  => dato_a_ram,

            dir_lectura   => dir_lectura_ram,
            dato_salida   => dato_desde_ram
        );

    inst_mux : multiplexor_displays
        port map (
            clk              => clk,
            reset            => reset,
            pulso_hab        => pulso_hab,
            dir_lectura_ram  => dir_lectura_ram,
            dato_ram_lectura => dato_desde_ram,
            apagado          => reset,
            anodos           => anodos,
            segmentos        => segmentos
        );

end architecture estructural;
