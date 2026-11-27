library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity interface is
  port (
    Clk        : in  std_logic;
    synchRst_n : in  std_logic;
    Addr       : in  std_logic_vector(1 downto 0);
    Wr         : in  std_logic;
    Rd         : in  std_logic;
    dataIn     : in  std_logic_vector(7 downto 0);
    D_Out      : out std_logic_vector(7 downto 0);
    set_Irq    : in  std_logic;
    Fifo_Full  : in  std_logic;
    Fifo_Empty : in  std_logic;
    raz_start  : in  std_logic;
    Irq_ELN_n  : out std_logic;
    ldCtrl     : out std_logic;
    start      : out std_logic;
    WrFifo     : out std_logic
  );
end entity interface;

architecture rtl of interface is

  signal RdOut       : std_logic;
  signal ldCtrl_i    : std_logic;
  signal Irq         : std_logic;
  signal IrqEN       : std_logic;
  signal start_reg   : std_logic;
  signal Eln_status  : std_logic_vector(7 downto 0);
  signal Eln_control : std_logic_vector(7 downto 0);

begin

  ---------------------------------------------------------------
  -- Décodeur d'adresses
  -- "00" : lecture statut | "01" : écriture contrôle | "10" : écriture FIFO
  ---------------------------------------------------------------
  decodeur : process(Addr, Wr, Rd)
  begin
    ldCtrl_i <= '0';
    WrFifo   <= '0';
    RdOut    <= '1';
    if Wr = '1' and Addr = "01" then
      ldCtrl_i <= '1';
    elsif Wr = '1' and Addr = "10" then
      WrFifo <= '1';
    elsif Rd = '1' and Addr = "00" then
      RdOut <= '0';
    end if;
  end process decodeur;

  ldCtrl <= ldCtrl_i;

  ---------------------------------------------------------------
  -- Registre de statut : bit2 = Irq, bit1 = Fifo_Full, bit0 = Fifo_Empty
  ---------------------------------------------------------------
  Eln_status <= "00000" & Irq & Fifo_Full & Fifo_Empty;

  Eln_status_process : process(Clk, synchRst_n)
  begin
    if synchRst_n = '0' then
      Irq <= '0';
    elsif rising_edge(Clk) then
      if set_Irq = '1' then
        Irq <= '1';
      end if;
    end if;
  end process Eln_status_process;

  ---------------------------------------------------------------
  -- Registre de contrôle : bit1 = IrqEN, bit0 = start
  ---------------------------------------------------------------
  Eln_control <= "000000" & IrqEN & start_reg;

  Eln_control_process : process(Clk, synchRst_n)
  begin
    if synchRst_n = '0' then
      start_reg <= '0';
      IrqEN     <= '0';
    elsif rising_edge(Clk) then
      if ldCtrl_i = '1' then
        start_reg <= dataIn(0);
	IrqEn <= dataIn(1) ; 
      elsif raz_start = '1' then
        start_reg <= '0';
      end if;
    end if;
  end process Eln_control_process;

  ---------------------------------------------------------------
  -- Multiplexeur de lecture
  ---------------------------------------------------------------
  D_Out <= Eln_status when RdOut = '0' else Eln_control;

 
  Irq_ELN_n <= not (Irq and IrqEN);
  start     <= start_reg;

end architecture rtl; 



library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity TX is 
port (
synchRst_n : in std_logic  ; 
clk : in std_logic ; 
CRC_EN : in std_logic ; 
CRC_int : in std_logic ; 
Data_out : in std_logic_vector ( 7 downto 0 ) ; 
load : in std_logic  ;
selload : in std_logic ; 
sel_tx : in std_logic_vector(1 downto 0 ) ; 
stuff : out std_logic ; 
lime : out std_logic_vector (7 downto 0 ) ;
fanion_en : in  std_logic
) ; 
end entity TX ; 

architecture RTL of TX is 
signal Tx : std_logic  ; 
signal Crc_out : std_logic_vector (7 downto 0 ) ; 
signal Crc : std_logic_vector (7 downto 0 ) ; 
signal Reg_bit : std_logic ;  
signal fanion_out : std_logic ; 
signal reg : std_logic_vector(7 downto 0);
variable fb : std_logic;
constant FANION : std_logic_vector(7 downto 0) := x"7E";
signal fanion_reg : std_logic_vector(7 downto 0 ) ;
begin 

Registre_decalage : process (clk ,synchRst_n ) 

begin  
if synchRst_n = '1' then 
	Reg_bit <= '0' ; 
elsif rising_edge(clk) then 
	if load ='1' and selload ='0' then 
	 reg <= Data_out ; 
	elsif selload ='1'  and load ='1' then
		reg <= Crc_out ;
	end if ; 
reg <= '0' & reg(6 downto 0 ) ; 
end if ; 
end process Registre_decalage ; 
Reg_bit<= reg(0) ; 

CRC8 : process (clk , synchRst_n )  
begin 
if synchRst_n= '1' then 
	Crc<= (others=> '0') ;
elsif rising_edge (clk ) then 
 	if CRC_int ='1' then
		Crc <= (others=> '0') ;
	elsif CRC_EN = '1' then 
		fb := Crc(7) XOR Reg_bit ;  
		Crc <= Crc(6 downto 0)& '0'  ;
	elsif fb = '1' then 
		Crc <= ( Crc (6 downto 0 ) &'0') Xor x"7" ; 
	end if  ;
end if ; 
end process CRC8  ;
Crc_out <= Crc ; 

fanion_1 :  process (clk , synchRst_n ) 
begin
if synchRst_n ='1' then 
	fanion_out <= '0' ;
elsif rising_edge (clk ) then 
if fanion_en = '1' then  
	fanion_reg <= FANION ; 
	end if ; 
fanion_reg <= '0' & fanion_reg(7 downto 1 )  ;
end  if ; 

end process fanion_1 ; 
fanion_out  <=  fanion_reg(0) ;
	

	
	
  

