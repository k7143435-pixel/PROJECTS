library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity Conversion_to_bdc is
port
(
    completvalue : in  std_logic_vector(5 downto 0);
    MS_bit       : out std_logic_vector(3 downto 0);
    LS_tbit      : out std_logic_vector(3 downto 0)
);
end Conversion_to_bdc;

architecture Conversion_to_bdc_ARC of Conversion_to_bdc is

signal LS_TEMP_6BIT : std_logic_vector(5 downto 0);

begin

LS_tbit <= LS_TEMP_6BIT(3 downto 0);

process(completvalue)
begin
    if completvalue < "001010" then          -- 0-9
        MS_bit <= "0000";
        LS_TEMP_6BIT <= completvalue;

    elsif completvalue < "010100" then      -- 10-19
        MS_bit <= "0001";
        LS_TEMP_6BIT <= completvalue - "001010";

    elsif completvalue < "011110" then      -- 20-29
        MS_bit <= "0010";
        LS_TEMP_6BIT <= completvalue - "010100";

    elsif completvalue < "101000" then      -- 30-39
        MS_bit <= "0011";
        LS_TEMP_6BIT <= completvalue - "011110";

    elsif completvalue < "110010" then      -- 40-49
        MS_bit <= "0100";
        LS_TEMP_6BIT <= completvalue - "101000";

    elsif completvalue < "111100" then      -- 50-59
        MS_bit <= "0101";
        LS_TEMP_6BIT <= completvalue - "110010";

    else
        MS_bit <= "0000";
        LS_TEMP_6BIT <= "000000";
    end if;
end process;

end Conversion_to_bdc_ARC;