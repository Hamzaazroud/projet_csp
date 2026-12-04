

# ---------- chronogrammes ----------
add wave -divider RESET
add wave /eln_top/Clk /eln_top/Reset_n /eln_top/syncRst_n
add wave -divider INTERFACE
add wave /eln_top/Addr /eln_top/Wr /eln_top/Rd
add wave -radix hex /eln_top/D_in /eln_top/D_out
add wave /eln_top/start /eln_top/Irq_ELN_n
add wave -divider FIFO
add wave /eln_top/wr_fifo /eln_top/rd_fifo /eln_top/fifo_empty /eln_top/fifo_full
add wave -radix hex /eln_top/fifo_data
add wave -divider FSM
add wave /eln_top/u_traitement/current_state /eln_top/tick_s
add wave -divider TX
add wave /eln_top/sel_tx /eln_top/load /eln_top/selload /eln_top/crc_en /eln_top/crc_init /eln_top/fanion_en /eln_top/stuff
add wave -radix hex /eln_top/u_tx/Crc
add wave /eln_top/u_tx/tx_bit /eln_top/Line

# ---------- outils ----------
set stream ""
set err 0
set pb ""
set pl ""
set nrzi_err 0
foreach e {init fanion data stuffingdata stuffingcrc crc} { set vu($e) 0 }

# avance d'1 periode d'horloge (40 ns) ; note l'etat de la FSM, le bit emis et verifie Line
proc pas {} {
    global stream vu pb pl nrzi_err
    run 40 ns
    set s [string tolower [examine /eln_top/u_traitement/current_state]]
    set vu($s) 1
    if {[examine /eln_top/tick_s] eq "1" && [examine /eln_top/init_fifo] eq "0"} {
        set b [examine /eln_top/u_tx/tx_bit]
        set l [examine /eln_top/Line]
        # Line montre le niveau apres le bit precedent : 0 => changement, 1 => pas de changement
        if {$pb ne "" && $pl ne ""} {
            if {($pb eq "0" && $l eq $pl) || ($pb eq "1" && $l ne $pl)} { incr nrzi_err }
        }
        set pb $b
        set pl $l
        append stream $b
    }
}
proc attendre {n} { for {set i 0} {$i < $n} {incr i} { pas } }

proc ecrire {adr val} {
    force -freeze /eln_top/Addr $adr 0
    force -freeze /eln_top/D_in $val 0
    force -freeze /eln_top/Wr 1 0
    pas
    force -freeze /eln_top/Wr 0 0
    pas
}
# lecture CPU : renvoie D_out en binaire (lire le statut efface Irq)
proc lire {adr} {
    force -freeze /eln_top/Addr $adr 0
    force -freeze /eln_top/Rd 1 0
    set v [examine -bin /eln_top/D_out]
    pas
    force -freeze /eln_top/Rd 0 0
    return $v
}
proc verif {nom val att} {
    global err
    if {$val eq $att} {
        echo "OK     : $nom ($val)"
    } else {
        echo "ERREUR : $nom = $val (attendu $att)"
        incr err
    }
}

# ---------- entrees au repos ----------
force -freeze /eln_top/Clk 0 0, 1 20 -repeat 40        ;# 25 MHz
force -freeze /eln_top/Addr 00 0
force -freeze /eln_top/D_in 16#00 0
force -freeze /eln_top/Wr 0 0
force -freeze /eln_top/Rd 0 0

echo "=== 1. RESET SYNCHRONISE ==="
force -freeze /eln_top/Reset_n 0 0
run 110 ns
verif "syncRst_n pendant le reset" [examine /eln_top/syncRst_n] 0
force -freeze /eln_top/Reset_n 1 0
pas
verif "syncRst_n apres 1 front" [examine /eln_top/syncRst_n] 0
pas
verif "syncRst_n apres 2 fronts" [examine /eln_top/syncRst_n] 1
attendre 30                                            ;# InitState puis premiers fanions

echo "=== 2. INTERFACE + FIFO ==="
verif "FIFO vide au depart" [examine /eln_top/fifo_empty] 1
ecrire 10 16#FF                                        ;# 1 octet : bourrage dans les donnees ET le CRC
verif "FIFO non vide apres ecriture" [examine /eln_top/fifo_empty] 0
ecrire 01 16#03                                        ;# Start (bit1) = 1, IrqEn (bit0) = 1
verif "ELNControl (Start=1, IrqEn=1)" [lire 01] 00000011

echo "=== 3. TRAME COMPLETE (16 us) ==="
attendre 400

echo "=== 4. ETATS DE LA FSM ==="
foreach e {init fanion data stuffingdata stuffingcrc crc} {
    verif "etat $e visite" $vu($e) 1
}

echo "=== 5. TX : FLUX ET CODAGE DE LINE ==="
# fanion + FF bourre + CRC F3 bourre + fanion
set attendu 01111110111110111110001111
append attendu 01111110
verif "flux de bits (fanion/donnees/CRC/fanion)" [expr {[string first $attendu $stream] >= 0}] 1
verif "Line : '0' = changement, '1' = pas de changement" $nrzi_err 0
echo "flux recu : $stream"

echo "=== 6. FIN DE TRAME ==="
verif "Irq_ELN_n actif (0)" [examine /eln_top/Irq_ELN_n] 0
verif "FIFO vide apres la trame" [examine /eln_top/fifo_empty] 1
verif "ELNControl (Start remis a 0 par l'ELN)" [lire 01] 00000001
verif "ELNStatus (Full=0, Empty=1, Irq=1)" [lire 00] 01000001
verif "Irq remis a 0 apres lecture du statut" [lire 00] 01000000
verif "Irq_ELN_n inactif (1)" [examine /eln_top/Irq_ELN_n] 1

echo "=== 7. PILE DE 4 OCTETS ==="
for {set k 1} {$k <= 4} {incr k} { ecrire 10 [format "16#%02X" $k] }
verif "pile pleine" [examine /eln_top/fifo_full] 1
verif "ELNStatus (Full=1, Empty=0, Irq=0)" [lire 00] 10000000

echo "====================================="
if {$err == 0} { echo "TOUS LES TESTS SONT OK" } else { echo "$err TEST(S) EN ERREUR" }
wave zoom range 0 ns 20 us
