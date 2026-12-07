library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity bcd_to_ssg_ON_basys3 is
port(
    bcd_to_ssg_OF_basys3 : in  std_logic_vector(3 downto 0);
    SSG          : out std_logic_vector(6 downto 0)
);
end bcd_to_ssg_ON_basys3;

architecture bcd_to_ssg_arc of bcd_to_ssg_ON_basys3 is
begin

process(bcd_to_ssg_OF_basys3)
begin
    case bcd_to_ssg_OF_basys3 is
        when "0000" => SSG <= "0000001"; -- "0"
        when "0001" => SSG <= "1001111"; -- "1"
        when "0010" => SSG <= "0010010"; -- "2"
        when "0011" => SSG <= "0000110"; -- "3"
        when "0100" => SSG <= "1001100"; -- "4"
        when "0101" => SSG <= "0100100"; -- "5"
        when "0110" => SSG <= "0100000"; -- "6"
        when "0111" => SSG <= "0001111"; -- "7"
        when "1000" => SSG <= "0000000"; -- "8"
        when "1001" => SSG <= "0000100"; -- "9"
        when others => SSG <= "1111111";
    end case;
end process;

end bcd_to_ssg_arc;