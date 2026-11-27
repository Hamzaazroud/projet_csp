-- Copyright (C) 2025  Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus Prime License Agreement,
-- the Altera IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Altera and sold by Altera or its authorized distributors.  Please
-- refer to the Altera Software License Subscription Agreements 
-- on the Quartus Prime software download page.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 25.1std.0 Build 1129 10/21/2025 SC Standard Edition"

-- DATE "11/20/2026 14:15:41"

-- 
-- Device: Altera 5CSEMA4U23C6 Package UFBGA672
-- 

-- 
-- This VHDL file should be used for Questa Altera FPGA (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	interface IS
    PORT (
	Clk : IN std_logic;
	Rst_n : IN std_logic;
	synchRst_n : IN std_logic;
	Addr : IN std_logic_vector(1 DOWNTO 0);
	Wr : IN std_logic;
	Rd : IN std_logic;
	dataIn : IN std_logic_vector(7 DOWNTO 0);
	D_Out : OUT std_logic_vector(7 DOWNTO 0);
	set_Irq : IN std_logic;
	Fifo_Full : IN std_logic;
	Fifo_Empty : IN std_logic;
	raz_start : IN std_logic;
	Irq_ELN_n : OUT std_logic;
	ldCtrl : OUT std_logic;
	start : OUT std_logic;
	WrFifo : OUT std_logic
	);
END interface;

-- Design Ports Information
-- dataIn[2]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[3]	=>  Location: PIN_T13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[4]	=>  Location: PIN_AE7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[5]	=>  Location: PIN_AF11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[6]	=>  Location: PIN_AH8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[7]	=>  Location: PIN_V10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[0]	=>  Location: PIN_AE22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[1]	=>  Location: PIN_AG28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[2]	=>  Location: PIN_AE24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[3]	=>  Location: PIN_AF15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[4]	=>  Location: PIN_Y13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[5]	=>  Location: PIN_Y19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[6]	=>  Location: PIN_AE8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- D_Out[7]	=>  Location: PIN_H4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Irq_ELN_n	=>  Location: PIN_AH21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ldCtrl	=>  Location: PIN_AC22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start	=>  Location: PIN_AG25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- WrFifo	=>  Location: PIN_AF22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Addr[0]	=>  Location: PIN_AF23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Addr[1]	=>  Location: PIN_AH26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Rd	=>  Location: PIN_AH22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fifo_Empty	=>  Location: PIN_AD23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fifo_Full	=>  Location: PIN_AG26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Wr	=>  Location: PIN_AE23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[0]	=>  Location: PIN_AH23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- raz_start	=>  Location: PIN_AH24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Clk	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Rst_n	=>  Location: PIN_AG23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dataIn[1]	=>  Location: PIN_AC23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- synchRst_n	=>  Location: PIN_AG24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- set_Irq	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF interface IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_Clk : std_logic;
SIGNAL ww_Rst_n : std_logic;
SIGNAL ww_synchRst_n : std_logic;
SIGNAL ww_Addr : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_Wr : std_logic;
SIGNAL ww_Rd : std_logic;
SIGNAL ww_dataIn : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_D_Out : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_set_Irq : std_logic;
SIGNAL ww_Fifo_Full : std_logic;
SIGNAL ww_Fifo_Empty : std_logic;
SIGNAL ww_raz_start : std_logic;
SIGNAL ww_Irq_ELN_n : std_logic;
SIGNAL ww_ldCtrl : std_logic;
SIGNAL ww_start : std_logic;
SIGNAL ww_WrFifo : std_logic;
SIGNAL \dataIn[2]~input_o\ : std_logic;
SIGNAL \dataIn[3]~input_o\ : std_logic;
SIGNAL \dataIn[4]~input_o\ : std_logic;
SIGNAL \dataIn[5]~input_o\ : std_logic;
SIGNAL \dataIn[6]~input_o\ : std_logic;
SIGNAL \dataIn[7]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \Clk~input_o\ : std_logic;
SIGNAL \Clk~inputCLKENA0_outclk\ : std_logic;
SIGNAL \raz_start~input_o\ : std_logic;
SIGNAL \Wr~input_o\ : std_logic;
SIGNAL \dataIn[0]~input_o\ : std_logic;
SIGNAL \Addr[0]~input_o\ : std_logic;
SIGNAL \Addr[1]~input_o\ : std_logic;
SIGNAL \start_reg~0_combout\ : std_logic;
SIGNAL \Rst_n~input_o\ : std_logic;
SIGNAL \start_reg~q\ : std_logic;
SIGNAL \Fifo_Empty~input_o\ : std_logic;
SIGNAL \Rd~input_o\ : std_logic;
SIGNAL \D_Out~0_combout\ : std_logic;
SIGNAL \dataIn[1]~input_o\ : std_logic;
SIGNAL \IrqEN~0_combout\ : std_logic;
SIGNAL \IrqEN~q\ : std_logic;
SIGNAL \Fifo_Full~input_o\ : std_logic;
SIGNAL \D_Out~1_combout\ : std_logic;
SIGNAL \set_Irq~input_o\ : std_logic;
SIGNAL \synchRst_n~input_o\ : std_logic;
SIGNAL \Irq~0_combout\ : std_logic;
SIGNAL \Irq~q\ : std_logic;
SIGNAL \D_Out~2_combout\ : std_logic;
SIGNAL \Irq_ELN_n~0_combout\ : std_logic;
SIGNAL \decodeur~0_combout\ : std_logic;
SIGNAL \decodeur~1_combout\ : std_logic;
SIGNAL \ALT_INV_Irq_ELN_n~0_combout\ : std_logic;
SIGNAL \ALT_INV_start_reg~q\ : std_logic;
SIGNAL \ALT_INV_IrqEN~q\ : std_logic;
SIGNAL \ALT_INV_Irq~q\ : std_logic;
SIGNAL \ALT_INV_set_Irq~input_o\ : std_logic;
SIGNAL \ALT_INV_synchRst_n~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_raz_start~input_o\ : std_logic;
SIGNAL \ALT_INV_dataIn[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_Wr~input_o\ : std_logic;
SIGNAL \ALT_INV_Fifo_Full~input_o\ : std_logic;
SIGNAL \ALT_INV_Fifo_Empty~input_o\ : std_logic;
SIGNAL \ALT_INV_Rd~input_o\ : std_logic;
SIGNAL \ALT_INV_Addr[1]~input_o\ : std_logic;
SIGNAL \ALT_INV_Addr[0]~input_o\ : std_logic;

BEGIN

ww_Clk <= Clk;
ww_Rst_n <= Rst_n;
ww_synchRst_n <= synchRst_n;
ww_Addr <= Addr;
ww_Wr <= Wr;
ww_Rd <= Rd;
ww_dataIn <= dataIn;
D_Out <= ww_D_Out;
ww_set_Irq <= set_Irq;
ww_Fifo_Full <= Fifo_Full;
ww_Fifo_Empty <= Fifo_Empty;
ww_raz_start <= raz_start;
Irq_ELN_n <= ww_Irq_ELN_n;
ldCtrl <= ww_ldCtrl;
start <= ww_start;
WrFifo <= ww_WrFifo;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_Irq_ELN_n~0_combout\ <= NOT \Irq_ELN_n~0_combout\;
\ALT_INV_start_reg~q\ <= NOT \start_reg~q\;
\ALT_INV_IrqEN~q\ <= NOT \IrqEN~q\;
\ALT_INV_Irq~q\ <= NOT \Irq~q\;
\ALT_INV_set_Irq~input_o\ <= NOT \set_Irq~input_o\;
\ALT_INV_synchRst_n~input_o\ <= NOT \synchRst_n~input_o\;
\ALT_INV_dataIn[1]~input_o\ <= NOT \dataIn[1]~input_o\;
\ALT_INV_raz_start~input_o\ <= NOT \raz_start~input_o\;
\ALT_INV_dataIn[0]~input_o\ <= NOT \dataIn[0]~input_o\;
\ALT_INV_Wr~input_o\ <= NOT \Wr~input_o\;
\ALT_INV_Fifo_Full~input_o\ <= NOT \Fifo_Full~input_o\;
\ALT_INV_Fifo_Empty~input_o\ <= NOT \Fifo_Empty~input_o\;
\ALT_INV_Rd~input_o\ <= NOT \Rd~input_o\;
\ALT_INV_Addr[1]~input_o\ <= NOT \Addr[1]~input_o\;
\ALT_INV_Addr[0]~input_o\ <= NOT \Addr[0]~input_o\;

-- Location: IOOBUF_X57_Y0_N19
\D_Out[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \D_Out~0_combout\,
	devoe => ww_devoe,
	o => ww_D_Out(0));

-- Location: IOOBUF_X65_Y0_N36
\D_Out[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \D_Out~1_combout\,
	devoe => ww_devoe,
	o => ww_D_Out(1));

-- Location: IOOBUF_X62_Y0_N42
\D_Out[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \D_Out~2_combout\,
	devoe => ww_devoe,
	o => ww_D_Out(2));

-- Location: IOOBUF_X36_Y0_N2
\D_Out[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_D_Out(3));

-- Location: IOOBUF_X38_Y0_N2
\D_Out[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_D_Out(4));

-- Location: IOOBUF_X68_Y10_N62
\D_Out[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_D_Out(5));

-- Location: IOOBUF_X14_Y0_N36
\D_Out[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_D_Out(6));

-- Location: IOOBUF_X2_Y61_N93
\D_Out[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => ww_D_Out(7));

-- Location: IOOBUF_X57_Y0_N53
\Irq_ELN_n~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Irq_ELN_n~0_combout\,
	devoe => ww_devoe,
	o => ww_Irq_ELN_n);

-- Location: IOOBUF_X64_Y0_N2
\ldCtrl~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \decodeur~0_combout\,
	devoe => ww_devoe,
	o => ww_ldCtrl);

-- Location: IOOBUF_X65_Y0_N19
\start~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \start_reg~q\,
	devoe => ww_devoe,
	o => ww_start);

-- Location: IOOBUF_X55_Y0_N42
\WrFifo~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \decodeur~1_combout\,
	devoe => ww_devoe,
	o => ww_WrFifo);

-- Location: IOIBUF_X21_Y61_N18
\Clk~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Clk,
	o => \Clk~input_o\);

-- Location: CLKCTRL_G14
\Clk~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \Clk~input_o\,
	outclk => \Clk~inputCLKENA0_outclk\);

-- Location: IOIBUF_X61_Y0_N52
\raz_start~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_raz_start,
	o => \raz_start~input_o\);

-- Location: IOIBUF_X62_Y0_N58
\Wr~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Wr,
	o => \Wr~input_o\);

-- Location: IOIBUF_X59_Y0_N35
\dataIn[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(0),
	o => \dataIn[0]~input_o\);

-- Location: IOIBUF_X59_Y0_N18
\Addr[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Addr(0),
	o => \Addr[0]~input_o\);

-- Location: IOIBUF_X64_Y0_N52
\Addr[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Addr(1),
	o => \Addr[1]~input_o\);

-- Location: LABCELL_X59_Y1_N36
\start_reg~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \start_reg~0_combout\ = ( \start_reg~q\ & ( \Addr[1]~input_o\ & ( !\raz_start~input_o\ ) ) ) # ( \start_reg~q\ & ( !\Addr[1]~input_o\ & ( (!\Wr~input_o\ & (!\raz_start~input_o\)) # (\Wr~input_o\ & ((!\Addr[0]~input_o\ & (!\raz_start~input_o\)) # 
-- (\Addr[0]~input_o\ & ((\dataIn[0]~input_o\))))) ) ) ) # ( !\start_reg~q\ & ( !\Addr[1]~input_o\ & ( (\Wr~input_o\ & (\dataIn[0]~input_o\ & \Addr[0]~input_o\)) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000011101010101000101100000000000000001010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_raz_start~input_o\,
	datab => \ALT_INV_Wr~input_o\,
	datac => \ALT_INV_dataIn[0]~input_o\,
	datad => \ALT_INV_Addr[0]~input_o\,
	datae => \ALT_INV_start_reg~q\,
	dataf => \ALT_INV_Addr[1]~input_o\,
	combout => \start_reg~0_combout\);

-- Location: IOIBUF_X59_Y0_N1
\Rst_n~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Rst_n,
	o => \Rst_n~input_o\);

-- Location: FF_X59_Y1_N38
start_reg : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputCLKENA0_outclk\,
	d => \start_reg~0_combout\,
	clrn => \Rst_n~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \start_reg~q\);

-- Location: IOIBUF_X57_Y0_N1
\Fifo_Empty~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fifo_Empty,
	o => \Fifo_Empty~input_o\);

-- Location: IOIBUF_X59_Y0_N52
\Rd~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Rd,
	o => \Rd~input_o\);

-- Location: LABCELL_X59_Y1_N45
\D_Out~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \D_Out~0_combout\ = ( \Rd~input_o\ & ( \Addr[1]~input_o\ & ( \start_reg~q\ ) ) ) # ( !\Rd~input_o\ & ( \Addr[1]~input_o\ & ( \start_reg~q\ ) ) ) # ( \Rd~input_o\ & ( !\Addr[1]~input_o\ & ( (!\Addr[0]~input_o\ & ((\Fifo_Empty~input_o\))) # 
-- (\Addr[0]~input_o\ & (\start_reg~q\)) ) ) ) # ( !\Rd~input_o\ & ( !\Addr[1]~input_o\ & ( \start_reg~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101000111010001110101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_start_reg~q\,
	datab => \ALT_INV_Addr[0]~input_o\,
	datac => \ALT_INV_Fifo_Empty~input_o\,
	datae => \ALT_INV_Rd~input_o\,
	dataf => \ALT_INV_Addr[1]~input_o\,
	combout => \D_Out~0_combout\);

-- Location: IOIBUF_X64_Y0_N18
\dataIn[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(1),
	o => \dataIn[1]~input_o\);

-- Location: LABCELL_X59_Y1_N24
\IrqEN~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \IrqEN~0_combout\ = ( \IrqEN~q\ & ( \Addr[0]~input_o\ & ( ((!\Wr~input_o\) # (\dataIn[1]~input_o\)) # (\Addr[1]~input_o\) ) ) ) # ( !\IrqEN~q\ & ( \Addr[0]~input_o\ & ( (!\Addr[1]~input_o\ & (\Wr~input_o\ & \dataIn[1]~input_o\)) ) ) ) # ( \IrqEN~q\ & ( 
-- !\Addr[0]~input_o\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111111111111100000010000000101101111111011111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_Addr[1]~input_o\,
	datab => \ALT_INV_Wr~input_o\,
	datac => \ALT_INV_dataIn[1]~input_o\,
	datae => \ALT_INV_IrqEN~q\,
	dataf => \ALT_INV_Addr[0]~input_o\,
	combout => \IrqEN~0_combout\);

-- Location: FF_X59_Y1_N26
IrqEN : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputCLKENA0_outclk\,
	d => \IrqEN~0_combout\,
	clrn => \Rst_n~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \IrqEN~q\);

-- Location: IOIBUF_X62_Y0_N75
\Fifo_Full~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fifo_Full,
	o => \Fifo_Full~input_o\);

-- Location: LABCELL_X59_Y1_N33
\D_Out~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \D_Out~1_combout\ = ( \Rd~input_o\ & ( \Addr[1]~input_o\ & ( \IrqEN~q\ ) ) ) # ( !\Rd~input_o\ & ( \Addr[1]~input_o\ & ( \IrqEN~q\ ) ) ) # ( \Rd~input_o\ & ( !\Addr[1]~input_o\ & ( (!\Addr[0]~input_o\ & ((\Fifo_Full~input_o\))) # (\Addr[0]~input_o\ & 
-- (\IrqEN~q\)) ) ) ) # ( !\Rd~input_o\ & ( !\Addr[1]~input_o\ & ( \IrqEN~q\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0101010101010101001101010011010101010101010101010101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_IrqEN~q\,
	datab => \ALT_INV_Fifo_Full~input_o\,
	datac => \ALT_INV_Addr[0]~input_o\,
	datae => \ALT_INV_Rd~input_o\,
	dataf => \ALT_INV_Addr[1]~input_o\,
	combout => \D_Out~1_combout\);

-- Location: IOIBUF_X55_Y0_N75
\set_Irq~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_set_Irq,
	o => \set_Irq~input_o\);

-- Location: IOIBUF_X61_Y0_N35
\synchRst_n~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_synchRst_n,
	o => \synchRst_n~input_o\);

-- Location: LABCELL_X59_Y1_N51
\Irq~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Irq~0_combout\ = ( \Irq~q\ & ( \synchRst_n~input_o\ ) ) # ( !\Irq~q\ & ( \synchRst_n~input_o\ & ( \set_Irq~input_o\ ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000001010101010101011111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_set_Irq~input_o\,
	datae => \ALT_INV_Irq~q\,
	dataf => \ALT_INV_synchRst_n~input_o\,
	combout => \Irq~0_combout\);

-- Location: FF_X59_Y1_N53
Irq : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \Clk~inputCLKENA0_outclk\,
	d => \Irq~0_combout\,
	clrn => \Rst_n~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Irq~q\);

-- Location: LABCELL_X59_Y1_N18
\D_Out~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \D_Out~2_combout\ = ( \Rd~input_o\ & ( !\Addr[1]~input_o\ & ( (!\Addr[0]~input_o\ & \Irq~q\) ) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011000000110000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Addr[0]~input_o\,
	datac => \ALT_INV_Irq~q\,
	datae => \ALT_INV_Rd~input_o\,
	dataf => \ALT_INV_Addr[1]~input_o\,
	combout => \D_Out~2_combout\);

-- Location: LABCELL_X59_Y1_N12
\Irq_ELN_n~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \Irq_ELN_n~0_combout\ = ( \IrqEN~q\ & ( \Irq~q\ ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_Irq~q\,
	dataf => \ALT_INV_IrqEN~q\,
	combout => \Irq_ELN_n~0_combout\);

-- Location: LABCELL_X59_Y1_N6
\decodeur~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \decodeur~0_combout\ = ( \Wr~input_o\ & ( (\Addr[0]~input_o\ & !\Addr[1]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Addr[0]~input_o\,
	datac => \ALT_INV_Addr[1]~input_o\,
	dataf => \ALT_INV_Wr~input_o\,
	combout => \decodeur~0_combout\);

-- Location: LABCELL_X59_Y1_N3
\decodeur~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \decodeur~1_combout\ = ( \Addr[1]~input_o\ & ( (\Wr~input_o\ & !\Addr[0]~input_o\) ) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000110000001100000011000000110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_Wr~input_o\,
	datac => \ALT_INV_Addr[0]~input_o\,
	dataf => \ALT_INV_Addr[1]~input_o\,
	combout => \decodeur~1_combout\);

-- Location: IOIBUF_X68_Y13_N4
\dataIn[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(2),
	o => \dataIn[2]~input_o\);

-- Location: IOIBUF_X18_Y0_N1
\dataIn[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(3),
	o => \dataIn[3]~input_o\);

-- Location: IOIBUF_X12_Y0_N35
\dataIn[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(4),
	o => \dataIn[4]~input_o\);

-- Location: IOIBUF_X17_Y0_N41
\dataIn[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(5),
	o => \dataIn[5]~input_o\);

-- Location: IOIBUF_X34_Y0_N52
\dataIn[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(6),
	o => \dataIn[6]~input_o\);

-- Location: IOIBUF_X6_Y0_N18
\dataIn[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_dataIn(7),
	o => \dataIn[7]~input_o\);

-- Location: MLABCELL_X19_Y43_N3
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;
END structure;


