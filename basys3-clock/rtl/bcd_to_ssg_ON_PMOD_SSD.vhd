library IEEE;
use IEEE.std_logic_1164.all;

entity bcd_to_ssg_ON_PMOD_SSD is
port(
    bcd_to_ssg_OF_PMOD        : in  std_logic_vector(3 downto 0);
    SSG_OF_PMOD_SSD  : out std_logic_vector(6 downto 0)
);
end bcd_to_ssg_ON_PMOD_SSD;

architecture bcd_to_ssg_ON_PMOD_SSD_arc of bcd_to_ssg_ON_PMOD_SSD is
begin

process(bcd_to_ssg_OF_PMOD)
begin
    case bcd_to_ssg_OF_PMOD is
        when "0000" => SSG_OF_PMOD_SSD <= "1111110"; -- 0
        when "0001" => SSG_OF_PMOD_SSD <= "0110000"; -- 1
        when "0010" => SSG_OF_PMOD_SSD <= "1101101"; -- 2
        when "0011" => SSG_OF_PMOD_SSD <= "1111001"; -- 3
        when "0100" => SSG_OF_PMOD_SSD <= "0110011"; -- 4
        when "0101" => SSG_OF_PMOD_SSD <= "1011011"; -- 5
        when "0110" => SSG_OF_PMOD_SSD <= "1011111"; -- 6
        when "0111" => SSG_OF_PMOD_SSD <= "1110000"; -- 7
        when "1000" => SSG_OF_PMOD_SSD <= "1111111"; -- 8
        when "1001" => SSG_OF_PMOD_SSD <= "1111011"; -- 9
        when others => SSG_OF_PMOD_SSD <= "0000000"; -- off
    end case;
end process;

end bcd_to_ssg_ON_PMOD_SSD_arc;