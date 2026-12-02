----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 27.10.2026 18:40:27
-- Design Name: 
-- Module Name: encoder_anti_noise - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity encoder_anti_noise is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           speed : in STD_LOGIC_VECTOR (15 downto 0);
           duty_in : in STD_LOGIC_VECTOR (15 downto 0);
           speed_out : out STD_LOGIC_VECTOR (15 downto 0));
end encoder_anti_noise;

architecture Behavioral of encoder_anti_noise is
    signal speed_old: integer := 0;
    signal duty_old: integer := 0;
begin
    process(clk)
    begin
        if(rising_edge(clk)) then
            if(rst = '1') then
                speed_old <= 0;
                duty_old <= 0;
                speed_out <= (others => '0');
            else
                duty_old <= to_integer(signed(duty_in));
                speed_old <= to_integer(signed(speed)); 
                if(abs(to_integer(signed(speed)) - speed_old) < abs(to_integer(signed(duty_in)) - duty_old)/20) then
                    speed_out <= speed;
                end if;
            end if;
        end if;
    end process;
end Behavioral;
