
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity TB_top_level_clock is

end TB_top_level_clock;


architecture top_level_clock_ARC of TB_top_level_clock is
component top_level_clock
port
(
    CLK         : in  std_logic;
    RESET       : in  std_logic;
    TEST_MODE   : in  std_logic;
    SSG_OF_BASYS3_OUT         : out std_logic_vector(6 downto 0);
    SSG_OF_PMOD_SSD_OUT   : out std_logic_vector(6 downto 0);
	catoda_out :       out  std_logic;
    anoda_out  :       out  std_logic_vector(3 downto 0);
	
	DATA_IN :IN  std_logic_vector(7 downto 0);
    LOAD :IN  std_logic
	
);
end component ;
signal   RESET,TEST_MODE : std_logic;
signal   CLK :  std_logic := '0';
 signal   SSG_OF_BASYS3_OUT         :  std_logic_vector(6 downto 0);

signal   SSG_OF_PMOD_SSD_OUT   :  std_logic_vector(6 downto 0);
signal   catoda_out :         std_logic;
signal   anoda_out  :        std_logic_vector(3 downto 0) ;
signal DATA_IN : std_logic_vector(7 downto 0);
signal LOAD    : std_logic;
begin
DUT:top_level_clock
port map
(
    CLK=>   CLK,
    RESET=> RESET,
    TEST_MODE => TEST_MODE,
    SSG_OF_BASYS3_OUT => SSG_OF_BASYS3_OUT,
    SSG_OF_PMOD_SSD_OUT => SSG_OF_PMOD_SSD_OUT,
    catoda_out => catoda_out,
	anoda_out => anoda_out,
	DATA_IN => DATA_IN,
	LOAD => LOAD
    );

RESET <= '1', '0' after 20 ns;
CLK <= not CLK  after 5 ns  ;


TEST_MODE<='1';



process
begin

wait for 417 ns;

LOAD <= '0' ;
DATA_IN <= "11000000";

wait for 20 ns ;
LOAD <= '1' ;
DATA_IN <= "00010111";

wait for 20 ns ;
LOAD <= '0' ;
DATA_IN <= "11000000";




wait for 20 ns ;
LOAD <= '1' ;
DATA_IN <= "01111010";


wait for 20 ns ;
LOAD <= '0' ;
DATA_IN <= "11000000";




wait for 20 ns ;
LOAD <= '1' ;
DATA_IN <= "10000000";


wait for 20 ns ;
LOAD <= '0' ;
DATA_IN <= "11000000";

wait ;


end process ;
end top_level_clock_ARC;