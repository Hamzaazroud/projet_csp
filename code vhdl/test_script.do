# ============================================================
# test_interface.do - Macro de test de l'entité interface
# ============================================================

# --- Chronogrammes ---
add wave -divider "Horloge / Reset"
add wave sim:/interface/Clk
add wave sim:/interface/synchRst_n
add wave -divider "Bus CPU"
add wave -radix binary sim:/interface/Addr
add wave sim:/interface/Wr
add wave sim:/interface/Rd
add wave -radix hex sim:/interface/dataIn
add wave -radix binary sim:/interface/D_Out
add wave -divider "Sorties decodeur"
add wave sim:/interface/ldCtrl
add wave sim:/interface/WrFifo
add wave sim:/interface/RdOut
add wave -divider "Registres"
add wave sim:/interface/start
add wave sim:/interface/IrqEN
add wave sim:/interface/Irq
add wave sim:/interface/Irq_ELN_n
add wave -radix binary sim:/interface/Eln_status
add wave -radix binary sim:/interface/Eln_control
add wave -divider "Entrees ELN"
add wave sim:/interface/set_Irq
add wave sim:/interface/raz_start
add wave sim:/interface/Fifo_Full
add wave sim:/interface/Fifo_Empty

# --- Horloge 50 MHz (période 20 ns) ---
force -freeze sim:/interface/Clk 0 0, 1 {10 ns} -r 20 ns

# --- Valeurs initiales ---
force sim:/interface/synchRst_n      0
force sim:/interface/Addr       00
force sim:/interface/Wr         0
force sim:/interface/Rd         0
force sim:/interface/dataIn     00000000
force sim:/interface/set_Irq    0
force sim:/interface/raz_start  0
force sim:/interface/Fifo_Full  0
force sim:/interface/Fifo_Empty 1
run 40 ns

# --- 1. Fin du reset asynchrone ---
force sim:/interface/synchRst_n 1
run 40 ns

# --- 2. Écriture registre contrôle (Addr=01) : start = dataIn(0) = 1 ---
force sim:/interface/Addr   01
force sim:/interface/dataIn 00000001
force sim:/interface/Wr     1
run 20 ns
force sim:/interface/Wr     0
run 40 ns
# Attendu : ldCtrl = 1 pendant 1 cycle, start = 1

# --- 3. Lecture registre contrôle (Addr /= 00) ---
force sim:/interface/Addr 01
force sim:/interface/Rd   1
run 20 ns
force sim:/interface/Rd   0
run 20 ns
# Attendu : D_Out = 00000001

# --- 4. RAZ de start par l'ELN ---
force sim:/interface/raz_start 1
run 20 ns
force sim:/interface/raz_start 0
run 40 ns
# Attendu : start = 0

# --- 5. Écriture FIFO (Addr=10) ---
force sim:/interface/Addr   10
force sim:/interface/dataIn 10101010
force sim:/interface/Wr     1
run 20 ns
force sim:/interface/Wr     0
run 40 ns
# Attendu : WrFifo = 1 pendant 1 cycle

# --- 6. Lecture statut (Addr=00), FIFO vide ---
force sim:/interface/Addr 00
force sim:/interface/Rd   1
run 20 ns
force sim:/interface/Rd   0
run 20 ns
# Attendu : D_Out = 00000001 (Fifo_Empty)

# --- 7. FIFO pleine ---
force sim:/interface/Fifo_Empty 0
force sim:/interface/Fifo_Full  1
force sim:/interface/Rd         1
run 20 ns
force sim:/interface/Rd         0
run 20 ns
# Attendu : D_Out = 00000010 (Fifo_Full)

# --- 8. Demande d'interruption ---
force sim:/interface/set_Irq 1
run 20 ns
force sim:/interface/set_Irq 0
run 40 ns
# Attendu : Irq = 1, Irq_ELN_n = 1 (masquée car IrqEN = 0)

# --- 9. Lecture statut avec Irq ---
force sim:/interface/Rd 1
run 20 ns
force sim:/interface/Rd 0
run 20 ns
# Attendu : D_Out = 00000110 (Irq + Fifo_Full)

# --- 10. Reset synchrone de Irq ---


# --- 11. Reset asynchrone global ---
force sim:/interface/Addr   01
force sim:/interface/dataIn 00000001
force sim:/interface/Wr     1
run 20 ns
force sim:/interface/Wr     0
run 20 ns
force sim:/interface/synchRst_n 0
run 20 ns
force sim:/interface/synchRst_n  1
run 40 ns
# Attendu : start = 1 puis retour à 0 dès Rst_n = 0

wave zoom full