----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.08.2026 17:21:49
-- Design Name: 
-- Module Name: pi - Behavioral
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
use IEEE.NUMERIC_STD.ALL; --Pour op?eration integer
use IEEE.MATH_REAL.ALL; --Pour param r?els

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity pi_BF is
    generic (
        a: integer := 10001; --Coefficient a*post_shift dans l'équation aux différences full précision
        b: integer := -9999; --Coefficient b*post_shift dans l'équation aux différences full précision
        post_shift: integer := 1000; --Coefficient de division à la fin
        Fe: integer := 5000; --Valeur de la fr?quence d'?chzntillonage
        clipping_low: integer := -6249; --Clipping bas
        clipping_high: integer := 6249); --Clipping haut
    Port ( reset : in STD_LOGIC; --Signal de reset du syst?me
           clk_125 : in STD_LOGIC; --Horloge de cadencage du syst?me
           target : in STD_LOGIC_VECTOR (15 downto 0); --Signal d'entr?e de r?f?rence
           feedback: in STD_LOGIC_VECTOR(15 downto 0); --Signal d'entr?e de feedback
           y_out : out STD_LOGIC_VECTOR (15 downto 0)); -- Vecteur de sortie
end pi_BF;

architecture Behavioral of pi_BF is
    signal compteur : integer := 0; --Compteur pour la synchro
    signal e_k: integer := 0; --Signal e[k]
    signal e_k_1: integer := 0; --Signal e[k-1]
    signal y_k_1: integer := 0; --Signal y[k]
    signal y_k : integer := 0; --Signal y[k-1]
begin
    -- Composant
    horloge: process(clk_125) --Process horloge
    begin
        if(rising_edge(clk_125)) then --Si front montant horloge
            if (reset = '1') then --Si reset actif
                compteur <= 0; --RAZ compteur
                y_k_1 <= 0; --RAZ y_k_1
                e_k <= 0; --RAZ e[k]
                e_k_1 <= 0; --RAZ e[k-1]
            else --Sinon
                if(compteur = (125000000/Fe -1)) then --Si le compteur est ? la valeur maximale
                    compteur <= 0; --RAZ compteur
                    y_k_1 <= y_k; --Sauvegarde ancienne valeur y[k] dans y[k-1]
                    e_k_1 <= e_k; --Sauvegarde de la valeur pr?c?dente de espilon
                    e_k <= to_integer(signed(target)) - to_integer(signed(feedback)); --Calcul epsilon
                else --Sinon
                    compteur <= compteur + 1; --Incr?mentation compteur
                end if;
            end if;
        end if;
    end process;
    
    --Combinatoire de sortie
    y_k <= y_k_1 + a*e_k + b*e_k_1; --Calcul de l'équation full précision
    y_out <= std_logic_vector(to_signed(clipping_low,16)) when (y_k/post_shift <= clipping_low) --Sortie clippée bas
        else std_logic_vector(to_signed(clipping_high,16)) when (y_k/post_shift >= clipping_high) --Sortie clippé haut
        else std_logic_vector(to_signed(y_k/post_shift, 16)); --Sortie non clipée
end Behavioral;
