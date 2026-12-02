----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.10.2026 08:14:56
-- Design Name: 
-- Module Name: passe_bas - Behavioral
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
use IEEE.numeric_std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity passe_bas is
    Port ( input : in STD_LOGIC_VECTOR (15 downto 0);
           output : out STD_LOGIC_VECTOR (15 downto 0);
           clk : in STD_LOGIC;
           rst : in STD_LOGIC);
end passe_bas;

architecture Behavioral of passe_bas is
    signal compteur: integer := 0; 
    signal e_k : integer := 0;
    signal y_k: integer := 0;
    signal y_k_1: integer := 0;
begin
    clock:process(clk)
    begin
        if(rst = '1') then
             compteur <= 0;
             e_k <= 0;
             y_k_1 <= 0;
        else
            if(rising_edge(clk)) then
                if (compteur /= (125000000/25000 -1)) then
                    compteur <= compteur + 1;
                else
                    compteur <= 0;
                    e_k <= to_integer(signed(input));
                    y_k_1 <= y_k;
                end if;
            end if;
        end if;
    end process;
    
    y_k <= e_k/50 + 50*y_k_1/51;
    output <= std_logic_vector(to_signed(y_k, 16));
end Behavioral;
