library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity fsm is
  port( Clk, syncRst_n : in std_logic;
        Tick, Stuff, FIFOEmpty,EndBit,Start : in std_logic;
        Load,RdFIFO,init,TickData,setIrqF,razStart,FanEn,CrcEn,CrcInit : out std_logic;
        SelTx : out std_logic_vector(1 downto 0);
        SelLoad: out std_logic);
end fsm;


architecture arch_fsm of fsm is
type state_fsm is (InitState, Fanion, Data, StuffingData, StuffingCRC, CRC);
signal  current_state, next_state : state_fsm;

begin

process(Clk, syncRst_n)
begin
    if syncRst_n = '0' then current_state <= InitState;
    elsif rising_edge(Clk) then current_state <= next_state;
    end if;
end process;

process(current_state, Tick, Stuff, FIFOEmpty, EndBit, Start)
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
            if Tick = '1' then
                next_state <= Fanion;
            end if;

        when Fanion =>
            if Start = '1' and EndBit = '1' and Tick = '1' and FIFOEmpty = '0' then
                CrcInit <= '1';
                SelLoad <= '1';
                Load    <= '1';
                TickData<= '1';
                RdFIFO  <= '1';
                FanEn <= '1';
                next_state <= Data;

            elsif Tick = '1' then
                FanEn <= '1';
                TickData<= '1';
                SelTx   <= "00";
                next_state <= Fanion;
            end if;
        
        when Data =>
            if Tick = '1' and EndBit = '0' and Stuff = '0' then
                TickData<= '1';
                CrcEn   <= '1';
                SelTx   <= "01";
                next_state <= Data;

            elsif Tick = '1' and EndBit = '1' and Stuff = '0' and FIFOEmpty = '0' then
                Load    <= '1';
                RdFIFO  <= '1';
                TickData<= '1';
                CrcEn   <= '1';
                SelTx   <= "01";
                next_state <= Data;

            elsif Tick = '1' and EndBit = '1' and Stuff = '0' and FIFOEmpty = '1' then
                SelLoad <= '0';
                Load    <= '1';
                TickData<= '1';
                CrcEn   <= '1';
                SelTx   <= "01";
                next_state <= CRC;

            elsif Tick = '1' and Stuff = '1' then
                CrcEn   <= '0';
                Load    <= '0';
                TickData<= '0';
                SelTx   <= "10";
                next_state <= StuffingData;
            end if;

        when StuffingData =>
            if Tick = '1' and FIFOEmpty = '1' and EndBit = '1' then
                Load    <= '1';
                SelLoad <= '0';
                TickData <= '1';
                CrcEn    <= '1';
                SelTx   <= "01";   
                next_state <= CRC;

            elsif Tick = '1' and FIFOEmpty = '0' and EndBit = '1' then
                Load     <= '1';
                RdFIFO   <= '1';
                TickData <= '1';
                CrcEn    <= '1';
                SelTx    <= "01";
                next_state <= Data;

            elsif Tick = '1' and EndBit = '0' then
                TickData <= '1';
                CrcEn    <= '1';
                SelTx    <= "01";
                next_state <= Data;
            end if;

        when CRC =>
            if Tick = '1' and EndBit = '0' and Stuff = '0' then
                TickData<= '1';
                SelTx   <= "01";
                next_state <= CRC;

            elsif Tick = '1' and EndBit = '1' and Stuff = '0' then
                TickData<= '1';
                setIrqF <= '1';
                razStart<= '1';
                selTx   <= "01";
                next_state <= Fanion;
            
            elsif Tick = '1' and Stuff = '1' then
                CrcEn   <= '0';
                Load    <= '0';
                TickData<= '0';
                SelTx   <= "10";
                next_state <= StuffingCRC;
            end if;

        when StuffingCRC =>
            if Tick = '1' and EndBit = '1' then
                TickData<= '1';
                setIrqF <= '1';
                razStart<= '1';
                selTx   <= "01";
                next_state <= Fanion;

            elsif Tick = '1' and EndBit = '0' then
                    TickData<= '1';
                    SelTx   <= "01";
                    next_state <= CRC;
            end if;

        when others =>
            next_state <= InitState;
    end case;
    end process;
end arch_fsm;
