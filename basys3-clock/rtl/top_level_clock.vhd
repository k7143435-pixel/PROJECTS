


library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity top_level_clock  is
port
(
    CLK         : in  std_logic;
    RESET       : in  std_logic;
    TEST_MODE   : in  std_logic;
    SSG_OF_BASYS3_OUT         : out std_logic_vector(6 downto 0);
    SSG_OF_PMOD_SSD_OUT   : out std_logic_vector(6 downto 0);
	catoda_out :       out  std_logic;
    anoda_out  :       out  std_logic_vector(3 downto 0) ;
	
	DATA_IN :IN  std_logic_vector(7 downto 0);
    LOAD :IN  std_logic
	) ;
end top_level_clock;

architecture top_level_clock_ARC of top_level_clock is

----CREAT CLOCK 

  component CLOCK is 
  port 
  (

    CLK         : in  std_logic;
    RESET       : in  std_logic;
    TEST_MODE   : in  std_logic;
    SECONDS_OUT : out std_logic_vector(5 downto 0);
    MINUTES_OUT : out std_logic_vector(5 downto 0);
    HOURS_OUT   : out std_logic_vector(4 downto 0) ;
	DATA_IN :IN  std_logic_vector(7 downto 0);
    LOAD :IN  std_logic
  );
  end component ;
  
--NUMBER TO BDC 
    component Conversion_to_bdc is
	port 
	(
    completvalue :in std_logic_vector(5 downto 0 );
    MS_bit : out std_logic_vector(3 downto 0 );
    LS_tbit : out  std_logic_vector(3 downto 0 )
    ); 
     end component ;

  component  bcd_to_ssg_ON_basys3 is
  port
  (
    bcd_to_ssg_OF_basys3 : in  std_logic_vector(3 downto 0);
    SSG          : out std_logic_vector(6 downto 0)

  );

      end component ;

  component bcd_to_ssg_ON_PMOD_SSD is
  port
  (
    bcd_to_ssg_OF_PMOD  : in  std_logic_vector(3 downto 0);
    SSG_OF_PMOD_SSD  : out std_logic_vector(6 downto 0)

  );
    end component ;


--

signal REFRESH_CNT : std_logic_vector(16 downto 0) := (others => '0');
signal SSG_CNTR    : std_logic_vector(1 downto 0)  := (others => '0');
--CREAT CLOCK 
signal SEC_OUT  : std_logic_vector(5 downto 0);
signal MIN_OUT  : std_logic_vector(5 downto 0);
signal HOUR_OUT : std_logic_vector(4 downto 0);
signal HOUR_OUT_6BIT : std_logic_vector(5 downto 0);

--Conversion_to_bdc
--NUMBER TO BDC basys
signal  MS_bit_SEC_OUT  : std_logic_vector(3 downto 0);
signal  LS_bit_SEC_OUT  : std_logic_vector(3 downto 0);
signal  MS_bit_MIN_OUT  : std_logic_vector(3 downto 0);
signal  LS_bit_MIN_OUT  : std_logic_vector(3 downto 0);

--NUMBER TO BDC pmod 

signal  MS_bit_HOURS_OUT : std_logic_vector(3 downto 0);
signal  LS_bit_HOURS_OUT : std_logic_vector(3 downto 0);

--bcd_to_ssg_ON_basys3_AFTER_DECODER

signal MS_bcd_to_ssg_ON_basys3_SEC : std_logic_vector(6 downto 0);
signal LS_bcd_to_ssg_ON_basys3_SEC : std_logic_vector(6 downto 0);
signal MS_bcd_to_ssg_ON_basys3_MIN : std_logic_vector(6 downto 0);
signal LS_bcd_to_ssg_ON_basys3_MIN : std_logic_vector(6 downto 0);

--bcd_to_ssg_ON_PMODSSD_AFTER_DECODER
signal MS_bcd_to_ssg_ON_PMOD_SSD_HOUR : std_logic_vector(6 downto 0);
signal LS_bcd_to_ssg_ON_PMOD_SSD_HOUR : std_logic_vector(6 downto 0);

begin




HOUR_OUT_6BIT <= '0' & HOUR_OUT;

U1 : CLOCK
port map(
    CLK         => CLK,
    RESET       => RESET,
    TEST_MODE   => TEST_MODE,
    SECONDS_OUT => SEC_OUT,
    MINUTES_OUT => MIN_OUT,
    HOURS_OUT   => HOUR_OUT ,
	DATA_IN => DATA_IN ,
	LOAD => LOAD 
	
);

-- Seconds to BCD
U2 : Conversion_to_bdc
port map(
    completvalue => SEC_OUT,
    MS_bit       => MS_bit_SEC_OUT,
    LS_tbit      => LS_bit_SEC_OUT
);

-- Minutes to BCD
U3 : Conversion_to_bdc
port map(
    completvalue => MIN_OUT,
    MS_bit       => MS_bit_MIN_OUT,
    LS_tbit      => LS_bit_MIN_OUT
);

-- Hours to BCD
U4 : Conversion_to_bdc
port map(
    completvalue => HOUR_OUT_6BIT,
    MS_bit       => MS_bit_HOURS_OUT,
    LS_tbit      => LS_bit_HOURS_OUT
);

-- Seconds tens to Basys3 7-segment
U5 : bcd_to_ssg_ON_basys3
port map(
    bcd_to_ssg_OF_basys3 => MS_bit_SEC_OUT,
    SSG                  => MS_bcd_to_ssg_ON_basys3_SEC
);

-- Seconds ones to Basys3 7-segment
U6 : bcd_to_ssg_ON_basys3
port map(
    bcd_to_ssg_OF_basys3 => LS_bit_SEC_OUT,
    SSG                  => LS_bcd_to_ssg_ON_basys3_SEC
);

-- Minutes tens to Basys3 7-segment
U7 : bcd_to_ssg_ON_basys3
port map(
    bcd_to_ssg_OF_basys3 => MS_bit_MIN_OUT,
    SSG                  => MS_bcd_to_ssg_ON_basys3_MIN
);

-- Minutes ones to Basys3 7-segment
U8 : bcd_to_ssg_ON_basys3
port map(
    bcd_to_ssg_OF_basys3 => LS_bit_MIN_OUT,
    SSG                  => LS_bcd_to_ssg_ON_basys3_MIN
);

-- Hours tens to PMOD-SSD
U9 : bcd_to_ssg_ON_PMOD_SSD
port map(
    bcd_to_ssg_OF_PMOD => MS_bit_HOURS_OUT,
    SSG_OF_PMOD_SSD        => MS_bcd_to_ssg_ON_PMOD_SSD_HOUR
);

-- Hours ones to PMOD-SSD
U10 : bcd_to_ssg_ON_PMOD_SSD
port map(
    bcd_to_ssg_OF_PMOD => LS_bit_HOURS_OUT,
    SSG_OF_PMOD_SSD        => LS_bcd_to_ssg_ON_PMOD_SSD_HOUR
);
	   
	   

--on Basys3


process(CLK, RESET)
begin
    if RESET = '1' then
        REFRESH_CNT <= (others => '0');
        SSG_CNTR    <= (others => '0');

    elsif rising_edge(CLK) then

        if REFRESH_CNT = "11000011010011111" then
            REFRESH_CNT <= (others => '0');

            if SSG_CNTR = "11" then
                SSG_CNTR <= (others => '0');
            else
                SSG_CNTR <= SSG_CNTR + 1;
            end if;

        else
            REFRESH_CNT <= REFRESH_CNT + 1;
        end if;

    end if;
end process;


-- Basys3 display MUX
process(SSG_CNTR,
        MS_bcd_to_ssg_ON_basys3_MIN,
        LS_bcd_to_ssg_ON_basys3_MIN,
        MS_bcd_to_ssg_ON_basys3_SEC,
        LS_bcd_to_ssg_ON_basys3_SEC)
begin
    case SSG_CNTR is

        when "00" =>
            SSG_OF_BASYS3_OUT       <= LS_bcd_to_ssg_ON_basys3_SEC;
            anoda_out <= "1110"; -- AN0 = אחדות שניות

        when "01" =>
            SSG_OF_BASYS3_OUT       <= MS_bcd_to_ssg_ON_basys3_SEC;
            anoda_out <= "1101"; -- AN1 = עשרות שניות

        when "10" =>
            SSG_OF_BASYS3_OUT       <= LS_bcd_to_ssg_ON_basys3_MIN;
            anoda_out <= "1011"; -- AN2 = אחדות דקות

        when "11" =>
            SSG_OF_BASYS3_OUT       <= MS_bcd_to_ssg_ON_basys3_MIN;
            anoda_out <= "0111"; -- AN3 = עשרות דקות
        when others =>
            SSG_OF_BASYS3_OUT       <= "1111111";
            anoda_out <= "1111"; 


    end case;
end process;    


---pmod-ssd 

process(SSG_CNTR, MS_bcd_to_ssg_ON_PMOD_SSD_HOUR, LS_bcd_to_ssg_ON_PMOD_SSD_HOUR)
begin
    case SSG_CNTR(0) is

        when '0' =>
            SSG_OF_PMOD_SSD_OUT <= LS_bcd_to_ssg_ON_PMOD_SSD_HOUR;
            catoda_out <= '0';

        when '1' =>
            SSG_OF_PMOD_SSD_OUT <= MS_bcd_to_ssg_ON_PMOD_SSD_HOUR;
            catoda_out <= '1';

        when others =>
            SSG_OF_PMOD_SSD_OUT <= "0000000";
            catoda_out <= '0';

    end case;
end process;
end top_level_clock_ARC;













