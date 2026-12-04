library IEEE;
use IEEE.std_logic_1164.all;

entity compteur is
    port (
        tx_bit    : in  std_logic;
        clk       : in  std_logic;
        NRZI_Out  : out std_logic;
        sycnRst_n : in  std_logic
    );
end entity compteur;

architecture rtl of compteur is
    signal tx_old : std_logic;
begin

    NRZI : process (clk, sycnRst_n)
    begin
        if sycnRst_n = '0' then
            tx_old   <= '1';
            NRZI_Out <= '1';
        elsif rising_edge(clk) then
          
            if tx_bit = tx_old then
                NRZI_Out <= '1';  
            else
                NRZI_Out <= '0';   
            end if;
        end if;
  tx_old <= tx_bit;	
    end process NRZI;

end architecture rtl;
