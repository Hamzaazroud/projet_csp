library IEEE;
use IEEE.std_logic_1164.all;

entity reset_sync is
    port (
        clk       : in  std_logic;
        Rst_n     : in  std_logic;   -- reset externe (bouton), actif a '0'
        syncRst_n : out std_logic    -- reset synchronise
    );
end entity reset_sync;

architecture rtl of reset_sync is
    signal rst_meta : std_logic;
    signal rst_s    : std_logic;
begin
    process (clk, Rst_n)
    begin
        if Rst_n = '0' then
            rst_meta <= '0';
            rst_s    <= '0';
        elsif rising_edge(clk) then
            rst_meta <= '1';
            rst_s    <= rst_meta;
        end if;
    end process;

    syncRst_n <= rst_s;
end architecture rtl;

library IEEE;
use IEEE.std_logic_1164.all;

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

  -- Decodeur : "00" lecture statut | "01" ecriture controle | "10" ecriture FIFO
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

  -- ELNStatus (offset 0, R) : bit7 = Full, bit6 = Empty, bit0 = Irq
  Eln_status <= Fifo_Full & Fifo_Empty & "00000" & Irq;

  Eln_status_process : process(Clk, synchRst_n)
  begin
    if synchRst_n = '0' then
      Irq <= '0';
    elsif rising_edge(Clk) then
      if set_Irq = '1' then
        Irq <= '1';
      elsif RdOut = '0' then       -- lecture du statut : Irq remis a 0
        Irq <= '0';
      end if;
    end if;
  end process Eln_status_process;

  -- ELNControl (offset 1, R/W) : bit1 = Start, bit0 = IrqEn
  Eln_control <= "000000" & start_reg & IrqEN;

  Eln_control_process : process(Clk, synchRst_n)
  begin
    if synchRst_n = '0' then
      start_reg <= '0';
      IrqEN     <= '0';
    elsif rising_edge(Clk) then
      if ldCtrl_i = '1' then
        start_reg <= dataIn(1);
        IrqEN     <= dataIn(0);
      elsif raz_start = '1' then
        start_reg <= '0';
      end if;
    end if;
  end process Eln_control_process;

  D_Out     <= Eln_status when RdOut = '0' else Eln_control;
  Irq_ELN_n <= not (Irq and IrqEN);
  start     <= start_reg;

end architecture rtl;
library IEEE;
use IEEE.std_logic_1164.all;

entity Traitement is
  port (
    Clk, syncRst_n : in  std_logic;
    Stuff, FIFOEmpty, Start : in std_logic;
    Load, RdFIFO, init, setIrqF, razStart, FanEn, CrcEn, CrcInit : out std_logic;
    SelTx   : out std_logic_vector(1 downto 0);
    SelLoad : out std_logic;
    Tick    : out std_logic          -- top de bit (1 cycle tous les 8), vers TX
  );
end entity Traitement;

architecture RTL of  Traitement is 

type state_fsm is (InitState, Fanion, Data, StuffingData, StuffingCRC, CRC);
signal  current_state, next_state : state_fsm;
signal    tick_i ,EndBit ,TickData: std_logic ;   
signal  dev  : integer  range 0 to 7 ; 
signal  dev_do : integer  range 0 to 7 ;

begin

process(Clk, syncRst_n)
begin
    if syncRst_n = '0' then current_state <= InitState;
    elsif rising_edge(Clk) then current_state <= next_state;
    end if;
end process;

FSM : process(current_state, tick_i, Stuff, FIFOEmpty, EndBit, Start)
begin
    next_state <= current_state;
    Load    <= '0';
    RdFIFO  <= '0';
    init    <= '0';
    TickData<= '0';
    SelLoad <= '1';
    SelTx   <= "00";
    setIrqF <= '0';
    razStart<= '0';
    FanEn   <= '0';
    CrcEn   <= '0';
    CrcInit <= '0';

    case current_state is
        when InitState =>
            init <= '1';
            if tick_i = '1' then
                next_state <= Fanion;
            end if;

        when Fanion =>
            if Start = '1' and EndBit = '1' and tick_i = '1' and FIFOEmpty = '0' then
                CrcInit <= '1';
                SelLoad <= '1';
                Load    <= '1';
                TickData<= '1';
                RdFIFO  <= '1';
                FanEn <= '1';
                next_state <= Data;

            elsif tick_i = '1' then
                FanEn <= '1';
                TickData<= '1';
                SelTx   <= "00";
                next_state <= Fanion;
            end if;
        
        when Data =>
            if tick_i = '1' and EndBit = '0' and Stuff = '0' then
                TickData<= '1';
                CrcEn   <= '1';
                SelTx   <= "01";
                next_state <= Data;

            elsif tick_i = '1' and EndBit = '1' and Stuff = '0' and FIFOEmpty = '0' then
                Load    <= '1';
                RdFIFO  <= '1';
                TickData<= '1';
                CrcEn   <= '1';
                SelTx   <= "01";
                next_state <= Data;

            elsif tick_i = '1' and EndBit = '1' and Stuff = '0' and FIFOEmpty = '1' then
                SelLoad <= '0';
                Load    <= '1';
                TickData<= '1';
                CrcEn   <= '1';
                SelTx   <= "01";
                next_state <= CRC;

            elsif tick_i = '1' and Stuff = '1' then
                CrcEn   <= '0';
                Load    <= '0';
                TickData<= '0';
                SelTx   <= "10";
                next_state <= StuffingData;
            end if;

        when StuffingData =>
            if tick_i = '1' and FIFOEmpty = '1' and EndBit = '1' then
                Load    <= '1';
                SelLoad <= '0';
                TickData <= '1';
                CrcEn    <= '1';
                SelTx   <= "01";   
                next_state <= CRC;

            elsif tick_i = '1' and FIFOEmpty = '0' and EndBit = '1' then
                Load     <= '1';
                RdFIFO   <= '1';
                TickData <= '1';
                CrcEn    <= '1';
                SelTx    <= "01";
                next_state <= Data;

            elsif tick_i = '1' and EndBit = '0' then
                TickData <= '1';
                CrcEn    <= '1';
                SelTx    <= "01";
                next_state <= Data;
            end if;

        when CRC =>
            if tick_i = '1' and EndBit = '0' and Stuff = '0' then
                TickData<= '1';
                SelTx   <= "01";
                next_state <= CRC;

            elsif tick_i = '1' and EndBit = '1' and Stuff = '0' then
                TickData<= '1';
                setIrqF <= '1';
                razStart<= '1';
                selTx   <= "01";
                next_state <= Fanion;
            
            elsif tick_i = '1' and Stuff = '1' then
                CrcEn   <= '0';
                Load    <= '0';
                TickData<= '0';
                SelTx   <= "10";
                next_state <= StuffingCRC;
            end if;

        when StuffingCRC =>
            if tick_i = '1' and EndBit = '1' then
                TickData<= '1';
                setIrqF <= '1';
                razStart<= '1';
                selTx   <= "01";
                next_state <= Fanion;

            elsif tick_i = '1' and EndBit = '0' then
                    TickData<= '1';
                    SelTx   <= "01";
                    next_state <= CRC;
            end if;

        when others =>
            next_state <= InitState;
    end case;
    end process FSM ; 

 freq_div_o : process (Clk,syncRst_n)  
begin 
	if syncRst_n = '0' then 
		tick_i <= '0' ;
		dev <= 0 ;
	elsif  rising_edge (Clk) then 
		if dev = 7 then 
			tick_i <= '1' ; 
			dev <= 0 ; 
		else 
			dev <=dev +1 ;
			tick_i <= '0' ;
		end if ;  
	 
	end if ; 
	
	end process  freq_div_o ; 

compteur_do : process (Clk, syncRst_n)
begin
    if syncRst_n = '0' then
        dev_do <= 0;
    elsif rising_edge(Clk) then
        if TickData = '1' then
            if dev_do = 7 then
                dev_do <= 0;
            else
                dev_do <= dev_do + 1;
            end if;
        end if;
    end if;
end process compteur_do;

EndBit <= '1' when dev_do = 7 else '0';

Tick <= tick_i;

end RTL ;
library IEEE;
use IEEE.std_logic_1164.all;

entity TX is
    port (
        synchRst_n : in  std_logic;
        clk        : in  std_logic;
        bit_en     : in  std_logic;                       -- Tick : 1 cycle par bit
        CRC_EN     : in  std_logic;
        CRC_int    : in  std_logic;
        Data_out   : in  std_logic_vector(7 downto 0);
        load       : in  std_logic;
        selload    : in  std_logic;                       -- '1' : octet FIFO, '0' : CRC
        sel_tx     : in  std_logic_vector(1 downto 0);    -- 00 fanion, 01 donnee, 10 bit insere
        fanion_en  : in  std_logic;
        stuff      : out std_logic;
        NRZI_Out   : out std_logic
    );
end entity TX;

architecture RTL of TX is
    constant FANION : std_logic_vector(7 downto 0) := x"7E";
    constant POLY   : std_logic_vector(7 downto 0) := x"07";

    signal reg        : std_logic_vector(7 downto 0);
    signal fanion_reg : std_logic_vector(7 downto 0);
    signal Crc        : std_logic_vector(7 downto 0);
    signal crc_next   : std_logic_vector(7 downto 0);
    signal Reg_bit    : std_logic;
    signal fanion_out : std_logic;
    signal Tx_bit     : std_logic;
    signal stuff_i    : std_logic;
    signal line_s     : std_logic;
    signal cnt        : integer range 0 to 4;
begin

    Reg_bit    <= reg(0);
    fanion_out <= fanion_reg(0);

    -- CRC apres prise en compte du bit courant (sert aussi au chargement du CRC)
    crc_next <= Crc                                  when CRC_EN = '0' else
                ((Crc(6 downto 0) & '0') xor POLY)   when (Crc(7) xor Reg_bit) = '1' else
                (Crc(6 downto 0) & '0');

    -- registre a decalage (LSB en premier)
    Registre_decalage : process (clk, synchRst_n)
    begin
        if synchRst_n = '0' then
            reg <= (others => '0');
        elsif rising_edge(clk) then
            if bit_en = '1' then
                if load = '1' then
                    if selload = '1' then
                        reg <= Data_out;
                    else
                        reg <= crc_next;
                    end if;
                elsif sel_tx = "01" then
                    reg <= '0' & reg(7 downto 1);
                end if;
            end if;
        end if;
    end process Registre_decalage;

    CRC8 : process (clk, synchRst_n)
    begin
        if synchRst_n = '0' then
            Crc <= (others => '0');
        elsif rising_edge(clk) then
            if bit_en = '1' then
                if CRC_int = '1' then
                    Crc <= (others => '0');
                else
                    Crc <= crc_next;
                end if;
            end if;
        end if;
    end process CRC8;

    fanion_1 : process (clk, synchRst_n)
    begin
        if synchRst_n = '0' then
            fanion_reg <= FANION;
        elsif rising_edge(clk) then
            if bit_en = '1' and fanion_en = '1' then
                fanion_reg <= fanion_reg(0) & fanion_reg(7 downto 1);
            end if;
        end if;
    end process fanion_1;

    -- multiplexeur : "10" et "11" donnent le 0 de bourrage
    with sel_tx select
        Tx_bit <= fanion_out when "00",
                  Reg_bit    when "01",
                  '0'        when others;

    -- bourrage : apres 5 '1' consecutifs (donnees + CRC seulement)
    compteur_bourrage : process (clk, synchRst_n)
    begin
        if synchRst_n = '0' then
            stuff_i <= '0';
            cnt     <= 0;
        elsif rising_edge(clk) then
            if bit_en = '1' then
                stuff_i <= '0';
                if sel_tx = "01" and Tx_bit = '1' then
                    if cnt = 4 then
                        stuff_i <= '1';
                        cnt     <= 0;
                    else
                        cnt <= cnt + 1;
                    end if;
                else
                    cnt <= 0;
                end if;
            end if;
        end if;
    end process compteur_bourrage;

    stuff <= stuff_i;

    -- codage de la ligne : '0' = changement de niveau, '1' = pas de changement
    NRZI : process (clk, synchRst_n)
    begin
        if synchRst_n = '0' then
            line_s <= '1';
        elsif rising_edge(clk) then
            if bit_en = '1' and Tx_bit = '0' then
                line_s <= not line_s;
            end if;
        end if;
    end process NRZI;

    NRZI_Out <= line_s;

end architecture RTL;
library IEEE;
use IEEE.std_logic_1164.all;

entity ELN_top is
    port (
        Clk       : in  std_logic;                      -- 25 MHz
        Reset_n   : in  std_logic;                      -- asynchrone, actif a '0'
        Addr      : in  std_logic_vector(1 downto 0);
        Wr, Rd    : in  std_logic;
        D_in      : in  std_logic_vector(7 downto 0);
        D_out     : out std_logic_vector(7 downto 0);
        Irq_ELN_n : out std_logic;
        Line      : out std_logic
    );
end entity ELN_top;

architecture rtl of ELN_top is
    signal syncRst_n : std_logic;
    signal start, raz_start, set_irq : std_logic;
    signal wr_fifo, rd_fifo, init_fifo : std_logic;
    signal fifo_empty, fifo_full : std_logic;
    signal fifo_data : std_logic_vector(7 downto 0);
    signal load, selload, crc_en, crc_init, fanion_en, stuff, tick_s : std_logic;
    signal sel_tx : std_logic_vector(1 downto 0);
begin

    u_rst : entity work.reset_sync
        port map (clk => Clk, Rst_n => Reset_n, syncRst_n => syncRst_n);

    u_interface : entity work.interface
        port map (
            Clk => Clk, synchRst_n => syncRst_n,
            Addr => Addr, Wr => Wr, Rd => Rd,
            dataIn => D_in, D_Out => D_out,
            set_Irq => set_irq, Fifo_Full => fifo_full, Fifo_Empty => fifo_empty,
            raz_start => raz_start, Irq_ELN_n => Irq_ELN_n,
            ldCtrl => open, start => start, WrFifo => wr_fifo);

    -- pile de 4 octets (2**2)
    u_fifo : entity work.FIFO_nMots_mBits
        generic map (DATA_WIDTH => 8, FIFO_SIZE => 2)
        port map (
            Horloge => Clk, initFifo => init_fifo,
            WrFifo => wr_fifo, RdFifo => rd_fifo,
            DataIn => D_in, DataOut => fifo_data,
            FifoLevel => open, FifoEmpty => fifo_empty, FifoFull => fifo_full);

    u_traitement : entity work.Traitement
        port map (
            Clk => Clk, syncRst_n => syncRst_n,
            Stuff => stuff, FIFOEmpty => fifo_empty, Start => start,
            Load => load, RdFIFO => rd_fifo, init => init_fifo,
            setIrqF => set_irq, razStart => raz_start, FanEn => fanion_en,
            CrcEn => crc_en, CrcInit => crc_init,
            SelTx => sel_tx, SelLoad => selload, Tick => tick_s);

    u_tx : entity work.TX
        port map (
            synchRst_n => syncRst_n, clk => Clk, bit_en => tick_s,
            CRC_EN => crc_en, CRC_int => crc_init, Data_out => fifo_data,
            load => load, selload => selload, sel_tx => sel_tx,
            fanion_en => fanion_en, stuff => stuff, NRZI_Out => Line);

end architecture rtl;
