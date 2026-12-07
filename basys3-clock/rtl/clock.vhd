
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity CLOCK is
port
(
    CLK         : in  std_logic;
    RESET       : in  std_logic;
    TEST_MODE   : in  std_logic;
    SECONDS_OUT : out std_logic_vector(5 downto 0);
    MINUTES_OUT : out std_logic_vector(5 downto 0);
    HOURS_OUT   : out std_logic_vector(4 downto 0);
	
	DATA_IN :IN  std_logic_vector(7 downto 0);
    LOAD :IN  std_logic
);
end CLOCK;

architecture CLOCK_ARC of CLOCK is
    signal TC_TIMEBASE : std_logic;
    signal Q_TIMEBASE  : std_logic_vector(26 downto 0);
    signal Q_SECONDS   : std_logic_vector(5 downto 0);
    signal Q_MINUTES   : std_logic_vector(5 downto 0);
    signal Q_HOURS     : std_logic_vector(4 downto 0);
	
    signal SEL_SECONDS   : std_logic;
    signal SEL_MINUTES   : std_logic;
    signal SEL_HOURS     : std_logic;
	
begin


---DECODER 
process(DATA_IN) 
begin
      SEL_SECONDS <='0' ; 
	  SEL_MINUTES <='0' ;
	  SEL_HOURS <='0' ; 
     case DATA_IN(7 downto 6 ) is 
	 
	 when "00" =>
	  
	  SEL_HOURS <='1' ; 

	 when "01" =>
	  SEL_MINUTES <='1' ;
	  
	 when "10" =>
	  SEL_SECONDS <='1'; 
	 
	 when others=>
      SEL_HOURS <='0' ; 
	  SEL_SECONDS <='0' ; 
	  SEL_MINUTES <='0' ;
	 
	 
	end case ; 
end process ;	
	 
	 
process
begin	 
	 

    wait until rising_edge(CLK);
    if (RESET = '1') then
        TC_TIMEBASE <= '0';
        Q_TIMEBASE <= (others => '0');

    else
        if (TEST_MODE = '1') then
            if (Q_TIMEBASE < 9) then
                Q_TIMEBASE <= Q_TIMEBASE + 1;
                TC_TIMEBASE <= '0';

            else
                TC_TIMEBASE <= '1';
                Q_TIMEBASE <= (others => '0');
            end if;

        else
            if (Q_TIMEBASE < 99999999) then
                Q_TIMEBASE <= Q_TIMEBASE + 1;
                TC_TIMEBASE <= '0';

            else
                TC_TIMEBASE <= '1';
                Q_TIMEBASE <= (others => '0');

            end if;
        end if;
    end if;

end process;

process
begin

    wait until rising_edge(CLK);
    if (RESET = '1') then
        Q_SECONDS <= (others => '0');

    else
	if (LOAD ='1' ) and (SEL_SECONDS ='1' ) then
	        if (DATA_IN(5 downto 0) < 60) then
			     Q_SECONDS <=DATA_IN(5 downto 0 ) ; 

			else
            Q_SECONDS <= (others => '0');
        end if;

    elsif (TC_TIMEBASE = '1') then
          if (Q_SECONDS < 59) then
            Q_SECONDS <= Q_SECONDS + 1;

            else
                Q_SECONDS <= (others => '0');

            end if;
        end if;
    end if;

end process;
SECONDS_OUT <= Q_SECONDS;

process
begin

    wait until rising_edge(CLK);
    if (RESET = '1') then
        Q_MINUTES <= (others => '0');

    else
	if (LOAD ='1' ) and (SEL_MINUTES ='1' ) then
	    if (DATA_IN(5 downto 0) < 60) then
		     Q_MINUTES <=DATA_IN(5 downto 0 ) ; 

		else
            Q_MINUTES <= (others => '0');
        end if;

    elsif ((TC_TIMEBASE = '1') and (Q_SECONDS = 59)) then
          if (Q_MINUTES < 59) then
                Q_MINUTES <= Q_MINUTES + 1;

            else
                Q_MINUTES <= (others => '0');

            end if;
        end if;
    end if;

end process;
MINUTES_OUT <= Q_MINUTES;

process
begin

    wait until rising_edge(CLK);
    if (RESET = '1') then
        Q_HOURS <= (others => '0');


    else
	if (LOAD ='1' ) and (SEL_HOURS ='1' ) then
	    if (DATA_IN(5 downto 0) <24) then 
			    Q_HOURS <=DATA_IN(4 downto 0 ) ;

		else
            Q_HOURS <= (others => '0');
        end if;

    elsif  ((TC_TIMEBASE = '1') and (Q_MINUTES = 59) and (Q_SECONDS = 59)) then
            if (Q_HOURS < 23) then
                Q_HOURS <= Q_HOURS + 1;

            else
                Q_HOURS <= (others => '0');

            end if;
        end if;
    end if;

end process;
HOURS_OUT <= Q_HOURS;

end CLOCK_ARC;