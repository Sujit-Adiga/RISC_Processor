-- Copyright (C) 2018  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 18.1.0 Build 625 09/12/2018 SJ Lite Edition"

-- DATE "05/03/2025 15:30:28"

-- 
-- Device: Altera 10M08DAF484C8G Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_H9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_G9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_F8,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	top_1 IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	rf_debug0 : OUT std_logic_vector(15 DOWNTO 0);
	rf_debug1 : OUT std_logic_vector(15 DOWNTO 0);
	rf_debug2 : OUT std_logic_vector(15 DOWNTO 0);
	im_instrA : OUT std_logic_vector(15 DOWNTO 0);
	alu_answer : OUT std_logic_vector(15 DOWNTO 0);
	pc : OUT std_logic_vector(4 DOWNTO 0);
	dm_debugA : OUT std_logic_vector(15 DOWNTO 0);
	dm_debugB : OUT std_logic_vector(15 DOWNTO 0)
	);
END top_1;

-- Design Ports Information
-- rf_debug0[0]	=>  Location: PIN_A3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[1]	=>  Location: PIN_J9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[2]	=>  Location: PIN_F3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[3]	=>  Location: PIN_H3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[4]	=>  Location: PIN_G20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[5]	=>  Location: PIN_AB9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[6]	=>  Location: PIN_W12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[7]	=>  Location: PIN_AA8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[8]	=>  Location: PIN_J3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[9]	=>  Location: PIN_W8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[10]	=>  Location: PIN_P13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[11]	=>  Location: PIN_E3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[12]	=>  Location: PIN_P3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[13]	=>  Location: PIN_B1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[14]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug0[15]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[0]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[1]	=>  Location: PIN_D8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[2]	=>  Location: PIN_D9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[3]	=>  Location: PIN_A5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[4]	=>  Location: PIN_N3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[5]	=>  Location: PIN_P10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[6]	=>  Location: PIN_N22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[7]	=>  Location: PIN_K6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[8]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[9]	=>  Location: PIN_M1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[10]	=>  Location: PIN_AA1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[11]	=>  Location: PIN_AB8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[12]	=>  Location: PIN_V10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[13]	=>  Location: PIN_B2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[14]	=>  Location: PIN_AB14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug1[15]	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[0]	=>  Location: PIN_C6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[1]	=>  Location: PIN_E9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[2]	=>  Location: PIN_A6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[3]	=>  Location: PIN_J10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[4]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[5]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[6]	=>  Location: PIN_T5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[7]	=>  Location: PIN_K22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[8]	=>  Location: PIN_V9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[9]	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[10]	=>  Location: PIN_M15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[11]	=>  Location: PIN_D7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[12]	=>  Location: PIN_W6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[13]	=>  Location: PIN_V5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[14]	=>  Location: PIN_N5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rf_debug2[15]	=>  Location: PIN_J11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[0]	=>  Location: PIN_F22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[1]	=>  Location: PIN_V17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[2]	=>  Location: PIN_W14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[3]	=>  Location: PIN_J8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[4]	=>  Location: PIN_A9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[5]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[6]	=>  Location: PIN_C8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[7]	=>  Location: PIN_H11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[8]	=>  Location: PIN_B8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[9]	=>  Location: PIN_F5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[10]	=>  Location: PIN_G4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[11]	=>  Location: PIN_H4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[12]	=>  Location: PIN_C7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[13]	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[14]	=>  Location: PIN_A2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- im_instrA[15]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[0]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[1]	=>  Location: PIN_E4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[2]	=>  Location: PIN_L8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[3]	=>  Location: PIN_W13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[4]	=>  Location: PIN_R15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[5]	=>  Location: PIN_C2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[6]	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[7]	=>  Location: PIN_J13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[8]	=>  Location: PIN_L15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[9]	=>  Location: PIN_N9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[10]	=>  Location: PIN_P14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[11]	=>  Location: PIN_G22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[12]	=>  Location: PIN_W7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[13]	=>  Location: PIN_AA10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[14]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alu_answer[15]	=>  Location: PIN_E8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pc[0]	=>  Location: PIN_B3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pc[1]	=>  Location: PIN_D10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pc[2]	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pc[3]	=>  Location: PIN_G3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- pc[4]	=>  Location: PIN_A4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[0]	=>  Location: PIN_D22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[1]	=>  Location: PIN_B4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[2]	=>  Location: PIN_R1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[3]	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[4]	=>  Location: PIN_P11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[5]	=>  Location: PIN_U15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[6]	=>  Location: PIN_F7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[7]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[8]	=>  Location: PIN_U18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[9]	=>  Location: PIN_P22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[10]	=>  Location: PIN_AA7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[11]	=>  Location: PIN_AB18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[12]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[13]	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[14]	=>  Location: PIN_D5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugA[15]	=>  Location: PIN_AB6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[0]	=>  Location: PIN_P4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[1]	=>  Location: PIN_D6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[2]	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[3]	=>  Location: PIN_F1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[4]	=>  Location: PIN_Y13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[5]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[6]	=>  Location: PIN_W17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[7]	=>  Location: PIN_R13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[8]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[9]	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[10]	=>  Location: PIN_V13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[11]	=>  Location: PIN_K9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[12]	=>  Location: PIN_V14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[13]	=>  Location: PIN_W4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[14]	=>  Location: PIN_F4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dm_debugB[15]	=>  Location: PIN_P1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_M8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_J4,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top_1 IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_rf_debug0 : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_rf_debug1 : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_rf_debug2 : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_im_instrA : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_alu_answer : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_pc : std_logic_vector(4 DOWNTO 0);
SIGNAL ww_dm_debugA : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_dm_debugB : std_logic_vector(15 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \rf_debug0[0]~output_o\ : std_logic;
SIGNAL \rf_debug0[1]~output_o\ : std_logic;
SIGNAL \rf_debug0[2]~output_o\ : std_logic;
SIGNAL \rf_debug0[3]~output_o\ : std_logic;
SIGNAL \rf_debug0[4]~output_o\ : std_logic;
SIGNAL \rf_debug0[5]~output_o\ : std_logic;
SIGNAL \rf_debug0[6]~output_o\ : std_logic;
SIGNAL \rf_debug0[7]~output_o\ : std_logic;
SIGNAL \rf_debug0[8]~output_o\ : std_logic;
SIGNAL \rf_debug0[9]~output_o\ : std_logic;
SIGNAL \rf_debug0[10]~output_o\ : std_logic;
SIGNAL \rf_debug0[11]~output_o\ : std_logic;
SIGNAL \rf_debug0[12]~output_o\ : std_logic;
SIGNAL \rf_debug0[13]~output_o\ : std_logic;
SIGNAL \rf_debug0[14]~output_o\ : std_logic;
SIGNAL \rf_debug0[15]~output_o\ : std_logic;
SIGNAL \rf_debug1[0]~output_o\ : std_logic;
SIGNAL \rf_debug1[1]~output_o\ : std_logic;
SIGNAL \rf_debug1[2]~output_o\ : std_logic;
SIGNAL \rf_debug1[3]~output_o\ : std_logic;
SIGNAL \rf_debug1[4]~output_o\ : std_logic;
SIGNAL \rf_debug1[5]~output_o\ : std_logic;
SIGNAL \rf_debug1[6]~output_o\ : std_logic;
SIGNAL \rf_debug1[7]~output_o\ : std_logic;
SIGNAL \rf_debug1[8]~output_o\ : std_logic;
SIGNAL \rf_debug1[9]~output_o\ : std_logic;
SIGNAL \rf_debug1[10]~output_o\ : std_logic;
SIGNAL \rf_debug1[11]~output_o\ : std_logic;
SIGNAL \rf_debug1[12]~output_o\ : std_logic;
SIGNAL \rf_debug1[13]~output_o\ : std_logic;
SIGNAL \rf_debug1[14]~output_o\ : std_logic;
SIGNAL \rf_debug1[15]~output_o\ : std_logic;
SIGNAL \rf_debug2[0]~output_o\ : std_logic;
SIGNAL \rf_debug2[1]~output_o\ : std_logic;
SIGNAL \rf_debug2[2]~output_o\ : std_logic;
SIGNAL \rf_debug2[3]~output_o\ : std_logic;
SIGNAL \rf_debug2[4]~output_o\ : std_logic;
SIGNAL \rf_debug2[5]~output_o\ : std_logic;
SIGNAL \rf_debug2[6]~output_o\ : std_logic;
SIGNAL \rf_debug2[7]~output_o\ : std_logic;
SIGNAL \rf_debug2[8]~output_o\ : std_logic;
SIGNAL \rf_debug2[9]~output_o\ : std_logic;
SIGNAL \rf_debug2[10]~output_o\ : std_logic;
SIGNAL \rf_debug2[11]~output_o\ : std_logic;
SIGNAL \rf_debug2[12]~output_o\ : std_logic;
SIGNAL \rf_debug2[13]~output_o\ : std_logic;
SIGNAL \rf_debug2[14]~output_o\ : std_logic;
SIGNAL \rf_debug2[15]~output_o\ : std_logic;
SIGNAL \im_instrA[0]~output_o\ : std_logic;
SIGNAL \im_instrA[1]~output_o\ : std_logic;
SIGNAL \im_instrA[2]~output_o\ : std_logic;
SIGNAL \im_instrA[3]~output_o\ : std_logic;
SIGNAL \im_instrA[4]~output_o\ : std_logic;
SIGNAL \im_instrA[5]~output_o\ : std_logic;
SIGNAL \im_instrA[6]~output_o\ : std_logic;
SIGNAL \im_instrA[7]~output_o\ : std_logic;
SIGNAL \im_instrA[8]~output_o\ : std_logic;
SIGNAL \im_instrA[9]~output_o\ : std_logic;
SIGNAL \im_instrA[10]~output_o\ : std_logic;
SIGNAL \im_instrA[11]~output_o\ : std_logic;
SIGNAL \im_instrA[12]~output_o\ : std_logic;
SIGNAL \im_instrA[13]~output_o\ : std_logic;
SIGNAL \im_instrA[14]~output_o\ : std_logic;
SIGNAL \im_instrA[15]~output_o\ : std_logic;
SIGNAL \alu_answer[0]~output_o\ : std_logic;
SIGNAL \alu_answer[1]~output_o\ : std_logic;
SIGNAL \alu_answer[2]~output_o\ : std_logic;
SIGNAL \alu_answer[3]~output_o\ : std_logic;
SIGNAL \alu_answer[4]~output_o\ : std_logic;
SIGNAL \alu_answer[5]~output_o\ : std_logic;
SIGNAL \alu_answer[6]~output_o\ : std_logic;
SIGNAL \alu_answer[7]~output_o\ : std_logic;
SIGNAL \alu_answer[8]~output_o\ : std_logic;
SIGNAL \alu_answer[9]~output_o\ : std_logic;
SIGNAL \alu_answer[10]~output_o\ : std_logic;
SIGNAL \alu_answer[11]~output_o\ : std_logic;
SIGNAL \alu_answer[12]~output_o\ : std_logic;
SIGNAL \alu_answer[13]~output_o\ : std_logic;
SIGNAL \alu_answer[14]~output_o\ : std_logic;
SIGNAL \alu_answer[15]~output_o\ : std_logic;
SIGNAL \pc[0]~output_o\ : std_logic;
SIGNAL \pc[1]~output_o\ : std_logic;
SIGNAL \pc[2]~output_o\ : std_logic;
SIGNAL \pc[3]~output_o\ : std_logic;
SIGNAL \pc[4]~output_o\ : std_logic;
SIGNAL \dm_debugA[0]~output_o\ : std_logic;
SIGNAL \dm_debugA[1]~output_o\ : std_logic;
SIGNAL \dm_debugA[2]~output_o\ : std_logic;
SIGNAL \dm_debugA[3]~output_o\ : std_logic;
SIGNAL \dm_debugA[4]~output_o\ : std_logic;
SIGNAL \dm_debugA[5]~output_o\ : std_logic;
SIGNAL \dm_debugA[6]~output_o\ : std_logic;
SIGNAL \dm_debugA[7]~output_o\ : std_logic;
SIGNAL \dm_debugA[8]~output_o\ : std_logic;
SIGNAL \dm_debugA[9]~output_o\ : std_logic;
SIGNAL \dm_debugA[10]~output_o\ : std_logic;
SIGNAL \dm_debugA[11]~output_o\ : std_logic;
SIGNAL \dm_debugA[12]~output_o\ : std_logic;
SIGNAL \dm_debugA[13]~output_o\ : std_logic;
SIGNAL \dm_debugA[14]~output_o\ : std_logic;
SIGNAL \dm_debugA[15]~output_o\ : std_logic;
SIGNAL \dm_debugB[0]~output_o\ : std_logic;
SIGNAL \dm_debugB[1]~output_o\ : std_logic;
SIGNAL \dm_debugB[2]~output_o\ : std_logic;
SIGNAL \dm_debugB[3]~output_o\ : std_logic;
SIGNAL \dm_debugB[4]~output_o\ : std_logic;
SIGNAL \dm_debugB[5]~output_o\ : std_logic;
SIGNAL \dm_debugB[6]~output_o\ : std_logic;
SIGNAL \dm_debugB[7]~output_o\ : std_logic;
SIGNAL \dm_debugB[8]~output_o\ : std_logic;
SIGNAL \dm_debugB[9]~output_o\ : std_logic;
SIGNAL \dm_debugB[10]~output_o\ : std_logic;
SIGNAL \dm_debugB[11]~output_o\ : std_logic;
SIGNAL \dm_debugB[12]~output_o\ : std_logic;
SIGNAL \dm_debugB[13]~output_o\ : std_logic;
SIGNAL \dm_debugB[14]~output_o\ : std_logic;
SIGNAL \dm_debugB[15]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \IncrPC[0]~12_combout\ : std_logic;
SIGNAL \NextPC[0]~feeder_combout\ : std_logic;
SIGNAL \PC_q~0_combout\ : std_logic;
SIGNAL \IncrPC[1]~4_combout\ : std_logic;
SIGNAL \NextPC[1]~feeder_combout\ : std_logic;
SIGNAL \PC_q~1_combout\ : std_logic;
SIGNAL \IncrPC[1]~5\ : std_logic;
SIGNAL \IncrPC[2]~6_combout\ : std_logic;
SIGNAL \NextPC[2]~feeder_combout\ : std_logic;
SIGNAL \PC_q~2_combout\ : std_logic;
SIGNAL \IncrPC[2]~7\ : std_logic;
SIGNAL \IncrPC[3]~8_combout\ : std_logic;
SIGNAL \NextPC[3]~feeder_combout\ : std_logic;
SIGNAL \PC_q~3_combout\ : std_logic;
SIGNAL \IncrPC[3]~9\ : std_logic;
SIGNAL \IncrPC[4]~10_combout\ : std_logic;
SIGNAL \NextPC[4]~feeder_combout\ : std_logic;
SIGNAL \PC_q~4_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~0_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~1_combout\ : std_logic;
SIGNAL \IF_ID_IR~0_combout\ : std_logic;
SIGNAL \Ra_add[0]~feeder_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~2_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~3_combout\ : std_logic;
SIGNAL \IF_ID_IR~1_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux14~0_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~4_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~5_combout\ : std_logic;
SIGNAL \IF_ID_IR~2_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux13~0_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux12~0_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~6_combout\ : std_logic;
SIGNAL \IF_ID_IR~3_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~7_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~8_combout\ : std_logic;
SIGNAL \IF_ID_IR~4_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~11_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~12_combout\ : std_logic;
SIGNAL \IF_ID_IR~6_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~9_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~10_combout\ : std_logic;
SIGNAL \IF_ID_IR~5_combout\ : std_logic;
SIGNAL \Rb_add[0]~0_combout\ : std_logic;
SIGNAL \Rb_add[0]~1_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~13_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~14_combout\ : std_logic;
SIGNAL \IF_ID_IR~7_combout\ : std_logic;
SIGNAL \Rb_add[1]~feeder_combout\ : std_logic;
SIGNAL \Rb_add[1]~2_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux30~0_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~15_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~16_combout\ : std_logic;
SIGNAL \IF_ID_IR~8_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux29~0_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux28~0_combout\ : std_logic;
SIGNAL \Rc_add[0]~1_combout\ : std_logic;
SIGNAL \Rc_add[0]~0_combout\ : std_logic;
SIGNAL \Rc_add[0]~2_combout\ : std_logic;
SIGNAL \instr_mem_inst|mem~17_combout\ : std_logic;
SIGNAL \IF_ID_IR~9_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux46~0_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux45~0_combout\ : std_logic;
SIGNAL \reg_mem_inst|Mux44~0_combout\ : std_logic;
SIGNAL \IF_ID_PC~0_combout\ : std_logic;
SIGNAL \im_instrA[3]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[3]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~1_combout\ : std_logic;
SIGNAL \im_instrA[4]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[4]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~2_combout\ : std_logic;
SIGNAL \im_instrA[5]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[5]~reg0_q\ : std_logic;
SIGNAL \im_instrA[6]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[6]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~3_combout\ : std_logic;
SIGNAL \im_instrA[7]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~4_combout\ : std_logic;
SIGNAL \im_instrA[8]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[8]~reg0_q\ : std_logic;
SIGNAL \im_instrA[9]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[9]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~5_combout\ : std_logic;
SIGNAL \im_instrA[10]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[10]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~6_combout\ : std_logic;
SIGNAL \im_instrA[11]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~7_combout\ : std_logic;
SIGNAL \im_instrA[12]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[12]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~8_combout\ : std_logic;
SIGNAL \im_instrA[13]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[13]~reg0_q\ : std_logic;
SIGNAL \IF_ID_PC~9_combout\ : std_logic;
SIGNAL \im_instrA[14]~reg0feeder_combout\ : std_logic;
SIGNAL \im_instrA[14]~reg0_q\ : std_logic;
SIGNAL \pc[0]~reg0feeder_combout\ : std_logic;
SIGNAL \pc[0]~reg0_q\ : std_logic;
SIGNAL \pc[1]~reg0_q\ : std_logic;
SIGNAL \pc[2]~reg0feeder_combout\ : std_logic;
SIGNAL \pc[2]~reg0_q\ : std_logic;
SIGNAL \pc[3]~reg0_q\ : std_logic;
SIGNAL \pc[4]~reg0feeder_combout\ : std_logic;
SIGNAL \pc[4]~reg0_q\ : std_logic;
SIGNAL IncrPC : std_logic_vector(4 DOWNTO 0);
SIGNAL Ra_add : std_logic_vector(2 DOWNTO 0);
SIGNAL Rb_add : std_logic_vector(2 DOWNTO 0);
SIGNAL Rc_add : std_logic_vector(2 DOWNTO 0);
SIGNAL IF_ID_IR : std_logic_vector(15 DOWNTO 0);
SIGNAL IF_ID_PC : std_logic_vector(15 DOWNTO 0);
SIGNAL \instr_mem_inst|instr\ : std_logic_vector(15 DOWNTO 0);
SIGNAL PC_q : std_logic_vector(4 DOWNTO 0);
SIGNAL NextPC : std_logic_vector(4 DOWNTO 0);
SIGNAL ALT_INV_Rc_add : std_logic_vector(0 DOWNTO 0);
SIGNAL ALT_INV_Rb_add : std_logic_vector(0 DOWNTO 0);
SIGNAL ALT_INV_Ra_add : std_logic_vector(0 DOWNTO 0);
SIGNAL \ALT_INV_reset~input_o\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
rf_debug0 <= ww_rf_debug0;
rf_debug1 <= ww_rf_debug1;
rf_debug2 <= ww_rf_debug2;
im_instrA <= ww_im_instrA;
alu_answer <= ww_alu_answer;
pc <= ww_pc;
dm_debugA <= ww_dm_debugA;
dm_debugB <= ww_dm_debugB;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
ALT_INV_Rc_add(0) <= NOT Rc_add(0);
ALT_INV_Rb_add(0) <= NOT Rb_add(0);
ALT_INV_Ra_add(0) <= NOT Ra_add(0);
\ALT_INV_reset~input_o\ <= NOT \reset~input_o\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: LCCOMB_X11_Y24_N20
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: IOOBUF_X11_Y25_N23
\rf_debug0[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_Ra_add(0),
	devoe => ww_devoe,
	o => \rf_debug0[0]~output_o\);

-- Location: IOOBUF_X10_Y21_N23
\rf_debug0[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux14~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug0[1]~output_o\);

-- Location: IOOBUF_X10_Y21_N9
\rf_debug0[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux13~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug0[2]~output_o\);

-- Location: IOOBUF_X10_Y20_N23
\rf_debug0[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux12~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug0[3]~output_o\);

-- Location: IOOBUF_X31_Y12_N23
\rf_debug0[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[4]~output_o\);

-- Location: IOOBUF_X17_Y0_N9
\rf_debug0[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[5]~output_o\);

-- Location: IOOBUF_X19_Y0_N23
\rf_debug0[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[6]~output_o\);

-- Location: IOOBUF_X15_Y0_N9
\rf_debug0[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[7]~output_o\);

-- Location: IOOBUF_X10_Y19_N9
\rf_debug0[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[8]~output_o\);

-- Location: IOOBUF_X11_Y0_N30
\rf_debug0[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[9]~output_o\);

-- Location: IOOBUF_X22_Y0_N9
\rf_debug0[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[10]~output_o\);

-- Location: IOOBUF_X10_Y22_N9
\rf_debug0[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[11]~output_o\);

-- Location: IOOBUF_X0_Y5_N16
\rf_debug0[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[12]~output_o\);

-- Location: IOOBUF_X1_Y10_N2
\rf_debug0[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[13]~output_o\);

-- Location: IOOBUF_X27_Y0_N9
\rf_debug0[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[14]~output_o\);

-- Location: IOOBUF_X31_Y20_N23
\rf_debug0[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug0[15]~output_o\);

-- Location: IOOBUF_X15_Y25_N2
\rf_debug1[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_Rb_add(0),
	devoe => ww_devoe,
	o => \rf_debug1[0]~output_o\);

-- Location: IOOBUF_X15_Y25_N16
\rf_debug1[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux30~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug1[1]~output_o\);

-- Location: IOOBUF_X15_Y25_N23
\rf_debug1[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux29~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug1[2]~output_o\);

-- Location: IOOBUF_X15_Y25_N30
\rf_debug1[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux28~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug1[3]~output_o\);

-- Location: IOOBUF_X0_Y6_N2
\rf_debug1[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[4]~output_o\);

-- Location: IOOBUF_X11_Y0_N2
\rf_debug1[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[5]~output_o\);

-- Location: IOOBUF_X31_Y5_N2
\rf_debug1[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[6]~output_o\);

-- Location: IOOBUF_X10_Y19_N23
\rf_debug1[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[7]~output_o\);

-- Location: IOOBUF_X29_Y25_N9
\rf_debug1[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[8]~output_o\);

-- Location: IOOBUF_X0_Y5_N9
\rf_debug1[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[9]~output_o\);

-- Location: IOOBUF_X6_Y0_N9
\rf_debug1[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[10]~output_o\);

-- Location: IOOBUF_X15_Y0_N2
\rf_debug1[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[11]~output_o\);

-- Location: IOOBUF_X15_Y0_N16
\rf_debug1[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[12]~output_o\);

-- Location: IOOBUF_X3_Y10_N30
\rf_debug1[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[13]~output_o\);

-- Location: IOOBUF_X22_Y0_N23
\rf_debug1[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[14]~output_o\);

-- Location: IOOBUF_X24_Y25_N30
\rf_debug1[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug1[15]~output_o\);

-- Location: IOOBUF_X13_Y25_N23
\rf_debug2[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_Rc_add(0),
	devoe => ww_devoe,
	o => \rf_debug2[0]~output_o\);

-- Location: IOOBUF_X13_Y25_N16
\rf_debug2[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux46~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug2[1]~output_o\);

-- Location: IOOBUF_X15_Y25_N9
\rf_debug2[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux45~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug2[2]~output_o\);

-- Location: IOOBUF_X17_Y25_N23
\rf_debug2[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \reg_mem_inst|Mux44~0_combout\,
	devoe => ww_devoe,
	o => \rf_debug2[3]~output_o\);

-- Location: IOOBUF_X27_Y25_N9
\rf_debug2[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[4]~output_o\);

-- Location: IOOBUF_X29_Y0_N23
\rf_debug2[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[5]~output_o\);

-- Location: IOOBUF_X0_Y2_N16
\rf_debug2[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[6]~output_o\);

-- Location: IOOBUF_X31_Y11_N23
\rf_debug2[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[7]~output_o\);

-- Location: IOOBUF_X15_Y0_N23
\rf_debug2[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[8]~output_o\);

-- Location: IOOBUF_X10_Y15_N2
\rf_debug2[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[9]~output_o\);

-- Location: IOOBUF_X31_Y13_N23
\rf_debug2[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[10]~output_o\);

-- Location: IOOBUF_X13_Y25_N30
\rf_debug2[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[11]~output_o\);

-- Location: IOOBUF_X3_Y0_N9
\rf_debug2[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[12]~output_o\);

-- Location: IOOBUF_X3_Y0_N23
\rf_debug2[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[13]~output_o\);

-- Location: IOOBUF_X0_Y7_N23
\rf_debug2[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[14]~output_o\);

-- Location: IOOBUF_X22_Y25_N16
\rf_debug2[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \rf_debug2[15]~output_o\);

-- Location: IOOBUF_X31_Y12_N2
\im_instrA[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \im_instrA[0]~output_o\);

-- Location: IOOBUF_X29_Y0_N2
\im_instrA[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \im_instrA[1]~output_o\);

-- Location: IOOBUF_X19_Y0_N2
\im_instrA[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \im_instrA[2]~output_o\);

-- Location: IOOBUF_X10_Y21_N16
\im_instrA[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[3]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[3]~output_o\);

-- Location: IOOBUF_X19_Y25_N16
\im_instrA[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[4]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[4]~output_o\);

-- Location: IOOBUF_X19_Y25_N30
\im_instrA[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[5]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[5]~output_o\);

-- Location: IOOBUF_X17_Y25_N9
\im_instrA[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[6]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[6]~output_o\);

-- Location: IOOBUF_X17_Y25_N30
\im_instrA[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[7]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[7]~output_o\);

-- Location: IOOBUF_X19_Y25_N23
\im_instrA[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[8]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[8]~output_o\);

-- Location: IOOBUF_X10_Y22_N16
\im_instrA[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[9]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[9]~output_o\);

-- Location: IOOBUF_X10_Y21_N2
\im_instrA[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[10]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[10]~output_o\);

-- Location: IOOBUF_X10_Y20_N2
\im_instrA[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[11]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[11]~output_o\);

-- Location: IOOBUF_X17_Y25_N16
\im_instrA[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[12]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[12]~output_o\);

-- Location: IOOBUF_X17_Y25_N2
\im_instrA[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[13]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[13]~output_o\);

-- Location: IOOBUF_X11_Y25_N16
\im_instrA[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \im_instrA[14]~reg0_q\,
	devoe => ww_devoe,
	o => \im_instrA[14]~output_o\);

-- Location: IOOBUF_X27_Y0_N23
\im_instrA[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \im_instrA[15]~output_o\);

-- Location: IOOBUF_X31_Y13_N9
\alu_answer[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[0]~output_o\);

-- Location: IOOBUF_X10_Y22_N2
\alu_answer[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[1]~output_o\);

-- Location: IOOBUF_X10_Y15_N16
\alu_answer[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[2]~output_o\);

-- Location: IOOBUF_X19_Y0_N16
\alu_answer[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[3]~output_o\);

-- Location: IOOBUF_X31_Y2_N23
\alu_answer[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[4]~output_o\);

-- Location: IOOBUF_X1_Y10_N30
\alu_answer[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[5]~output_o\);

-- Location: IOOBUF_X29_Y25_N2
\alu_answer[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[6]~output_o\);

-- Location: IOOBUF_X27_Y25_N2
\alu_answer[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[7]~output_o\);

-- Location: IOOBUF_X31_Y17_N16
\alu_answer[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[8]~output_o\);

-- Location: IOOBUF_X0_Y3_N23
\alu_answer[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[9]~output_o\);

-- Location: IOOBUF_X31_Y5_N16
\alu_answer[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[10]~output_o\);

-- Location: IOOBUF_X31_Y12_N9
\alu_answer[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[11]~output_o\);

-- Location: IOOBUF_X9_Y0_N2
\alu_answer[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[12]~output_o\);

-- Location: IOOBUF_X19_Y0_N30
\alu_answer[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[13]~output_o\);

-- Location: IOOBUF_X31_Y9_N2
\alu_answer[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[14]~output_o\);

-- Location: IOOBUF_X6_Y10_N23
\alu_answer[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \alu_answer[15]~output_o\);

-- Location: IOOBUF_X11_Y25_N30
\pc[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \pc[0]~reg0_q\,
	devoe => ww_devoe,
	o => \pc[0]~output_o\);

-- Location: IOOBUF_X13_Y25_N9
\pc[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \pc[1]~reg0_q\,
	devoe => ww_devoe,
	o => \pc[1]~output_o\);

-- Location: IOOBUF_X19_Y25_N2
\pc[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \pc[2]~reg0_q\,
	devoe => ww_devoe,
	o => \pc[2]~output_o\);

-- Location: IOOBUF_X10_Y20_N9
\pc[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \pc[3]~reg0_q\,
	devoe => ww_devoe,
	o => \pc[3]~output_o\);

-- Location: IOOBUF_X13_Y25_N2
\pc[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \pc[4]~reg0_q\,
	devoe => ww_devoe,
	o => \pc[4]~output_o\);

-- Location: IOOBUF_X31_Y15_N9
\dm_debugA[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[0]~output_o\);

-- Location: IOOBUF_X6_Y10_N2
\dm_debugA[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[1]~output_o\);

-- Location: IOOBUF_X0_Y2_N2
\dm_debugA[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[2]~output_o\);

-- Location: IOOBUF_X22_Y25_N2
\dm_debugA[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[3]~output_o\);

-- Location: IOOBUF_X17_Y0_N23
\dm_debugA[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[4]~output_o\);

-- Location: IOOBUF_X27_Y0_N2
\dm_debugA[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[5]~output_o\);

-- Location: IOOBUF_X6_Y10_N30
\dm_debugA[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[6]~output_o\);

-- Location: IOOBUF_X29_Y0_N30
\dm_debugA[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[7]~output_o\);

-- Location: IOOBUF_X31_Y1_N23
\dm_debugA[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[8]~output_o\);

-- Location: IOOBUF_X31_Y4_N2
\dm_debugA[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[9]~output_o\);

-- Location: IOOBUF_X13_Y0_N9
\dm_debugA[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[10]~output_o\);

-- Location: IOOBUF_X29_Y0_N16
\dm_debugA[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[11]~output_o\);

-- Location: IOOBUF_X22_Y25_N9
\dm_debugA[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[12]~output_o\);

-- Location: IOOBUF_X22_Y25_N30
\dm_debugA[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[13]~output_o\);

-- Location: IOOBUF_X3_Y10_N9
\dm_debugA[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[14]~output_o\);

-- Location: IOOBUF_X13_Y0_N2
\dm_debugA[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugA[15]~output_o\);

-- Location: IOOBUF_X0_Y7_N2
\dm_debugB[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[0]~output_o\);

-- Location: IOOBUF_X1_Y10_N9
\dm_debugB[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[1]~output_o\);

-- Location: IOOBUF_X0_Y8_N2
\dm_debugB[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[2]~output_o\);

-- Location: IOOBUF_X0_Y8_N9
\dm_debugB[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[3]~output_o\);

-- Location: IOOBUF_X24_Y0_N23
\dm_debugB[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[4]~output_o\);

-- Location: IOOBUF_X24_Y0_N9
\dm_debugB[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[5]~output_o\);

-- Location: IOOBUF_X29_Y0_N9
\dm_debugB[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[6]~output_o\);

-- Location: IOOBUF_X22_Y0_N16
\dm_debugB[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[7]~output_o\);

-- Location: IOOBUF_X31_Y15_N2
\dm_debugB[8]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[8]~output_o\);

-- Location: IOOBUF_X27_Y0_N16
\dm_debugB[9]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[9]~output_o\);

-- Location: IOOBUF_X19_Y0_N9
\dm_debugB[10]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[10]~output_o\);

-- Location: IOOBUF_X10_Y18_N23
\dm_debugB[11]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[11]~output_o\);

-- Location: IOOBUF_X27_Y0_N30
\dm_debugB[12]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[12]~output_o\);

-- Location: IOOBUF_X9_Y0_N30
\dm_debugB[13]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[13]~output_o\);

-- Location: IOOBUF_X10_Y22_N23
\dm_debugB[14]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[14]~output_o\);

-- Location: IOOBUF_X0_Y3_N2
\dm_debugB[15]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \dm_debugB[15]~output_o\);

-- Location: IOIBUF_X0_Y6_N15
\clk~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G3
\clk~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X10_Y20_N15
\reset~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: LCCOMB_X18_Y21_N18
\IncrPC[0]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IncrPC[0]~12_combout\ = !PC_q(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => PC_q(0),
	combout => \IncrPC[0]~12_combout\);

-- Location: FF_X18_Y21_N19
\IncrPC[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IncrPC[0]~12_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IncrPC(0));

-- Location: LCCOMB_X18_Y21_N20
\NextPC[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \NextPC[0]~feeder_combout\ = IncrPC(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IncrPC(0),
	combout => \NextPC[0]~feeder_combout\);

-- Location: FF_X18_Y21_N21
\NextPC[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \NextPC[0]~feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => NextPC(0));

-- Location: LCCOMB_X15_Y21_N30
\PC_q~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PC_q~0_combout\ = (!\reset~input_o\ & NextPC(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => NextPC(0),
	combout => \PC_q~0_combout\);

-- Location: FF_X15_Y21_N31
\PC_q[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \PC_q~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => PC_q(0));

-- Location: LCCOMB_X15_Y21_N16
\IncrPC[1]~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IncrPC[1]~4_combout\ = (PC_q(0) & (PC_q(1) $ (VCC))) # (!PC_q(0) & (PC_q(1) & VCC))
-- \IncrPC[1]~5\ = CARRY((PC_q(0) & PC_q(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(0),
	datab => PC_q(1),
	datad => VCC,
	combout => \IncrPC[1]~4_combout\,
	cout => \IncrPC[1]~5\);

-- Location: FF_X15_Y21_N17
\IncrPC[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IncrPC[1]~4_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IncrPC(1));

-- Location: LCCOMB_X14_Y21_N20
\NextPC[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \NextPC[1]~feeder_combout\ = IncrPC(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IncrPC(1),
	combout => \NextPC[1]~feeder_combout\);

-- Location: FF_X14_Y21_N21
\NextPC[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \NextPC[1]~feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => NextPC(1));

-- Location: LCCOMB_X15_Y21_N0
\PC_q~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PC_q~1_combout\ = (!\reset~input_o\ & NextPC(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => NextPC(1),
	combout => \PC_q~1_combout\);

-- Location: FF_X15_Y21_N1
\PC_q[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \PC_q~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => PC_q(1));

-- Location: LCCOMB_X15_Y21_N18
\IncrPC[2]~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IncrPC[2]~6_combout\ = (PC_q(2) & (!\IncrPC[1]~5\)) # (!PC_q(2) & ((\IncrPC[1]~5\) # (GND)))
-- \IncrPC[2]~7\ = CARRY((!\IncrPC[1]~5\) # (!PC_q(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(2),
	datad => VCC,
	cin => \IncrPC[1]~5\,
	combout => \IncrPC[2]~6_combout\,
	cout => \IncrPC[2]~7\);

-- Location: FF_X15_Y21_N19
\IncrPC[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IncrPC[2]~6_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IncrPC(2));

-- Location: LCCOMB_X18_Y21_N14
\NextPC[2]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \NextPC[2]~feeder_combout\ = IncrPC(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IncrPC(2),
	combout => \NextPC[2]~feeder_combout\);

-- Location: FF_X18_Y21_N15
\NextPC[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \NextPC[2]~feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => NextPC(2));

-- Location: LCCOMB_X15_Y21_N6
\PC_q~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PC_q~2_combout\ = (!\reset~input_o\ & NextPC(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => NextPC(2),
	combout => \PC_q~2_combout\);

-- Location: FF_X15_Y21_N7
\PC_q[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \PC_q~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => PC_q(2));

-- Location: LCCOMB_X15_Y21_N20
\IncrPC[3]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IncrPC[3]~8_combout\ = (PC_q(3) & (\IncrPC[2]~7\ $ (GND))) # (!PC_q(3) & (!\IncrPC[2]~7\ & VCC))
-- \IncrPC[3]~9\ = CARRY((PC_q(3) & !\IncrPC[2]~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => PC_q(3),
	datad => VCC,
	cin => \IncrPC[2]~7\,
	combout => \IncrPC[3]~8_combout\,
	cout => \IncrPC[3]~9\);

-- Location: FF_X15_Y21_N21
\IncrPC[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IncrPC[3]~8_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IncrPC(3));

-- Location: LCCOMB_X18_Y21_N28
\NextPC[3]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \NextPC[3]~feeder_combout\ = IncrPC(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IncrPC(3),
	combout => \NextPC[3]~feeder_combout\);

-- Location: FF_X18_Y21_N29
\NextPC[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \NextPC[3]~feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => NextPC(3));

-- Location: LCCOMB_X15_Y21_N8
\PC_q~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PC_q~3_combout\ = (!\reset~input_o\ & NextPC(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => NextPC(3),
	combout => \PC_q~3_combout\);

-- Location: FF_X15_Y21_N9
\PC_q[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \PC_q~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => PC_q(3));

-- Location: LCCOMB_X15_Y21_N22
\IncrPC[4]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IncrPC[4]~10_combout\ = \IncrPC[3]~9\ $ (PC_q(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => PC_q(4),
	cin => \IncrPC[3]~9\,
	combout => \IncrPC[4]~10_combout\);

-- Location: FF_X15_Y21_N23
\IncrPC[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IncrPC[4]~10_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IncrPC(4));

-- Location: LCCOMB_X14_Y21_N14
\NextPC[4]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \NextPC[4]~feeder_combout\ = IncrPC(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IncrPC(4),
	combout => \NextPC[4]~feeder_combout\);

-- Location: FF_X14_Y21_N15
\NextPC[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \NextPC[4]~feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => NextPC(4));

-- Location: LCCOMB_X14_Y21_N28
\PC_q~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \PC_q~4_combout\ = (!\reset~input_o\ & NextPC(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datac => NextPC(4),
	combout => \PC_q~4_combout\);

-- Location: FF_X14_Y21_N29
\PC_q[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \PC_q~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => PC_q(4));

-- Location: LCCOMB_X15_Y21_N26
\instr_mem_inst|mem~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~0_combout\ = (PC_q(3)) # ((!PC_q(2) & (!PC_q(1) & PC_q(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(2),
	datab => PC_q(1),
	datac => PC_q(3),
	datad => PC_q(0),
	combout => \instr_mem_inst|mem~0_combout\);

-- Location: LCCOMB_X14_Y21_N18
\instr_mem_inst|mem~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~1_combout\ = (!PC_q(4) & !\instr_mem_inst|mem~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => PC_q(4),
	datad => \instr_mem_inst|mem~0_combout\,
	combout => \instr_mem_inst|mem~1_combout\);

-- Location: FF_X14_Y21_N19
\instr_mem_inst|instr[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(9));

-- Location: LCCOMB_X14_Y21_N24
\IF_ID_IR~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~0_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \instr_mem_inst|instr\(9),
	combout => \IF_ID_IR~0_combout\);

-- Location: FF_X14_Y21_N25
\IF_ID_IR[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(3));

-- Location: LCCOMB_X11_Y21_N24
\Ra_add[0]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Ra_add[0]~feeder_combout\ = IF_ID_IR(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_IR(3),
	combout => \Ra_add[0]~feeder_combout\);

-- Location: FF_X11_Y21_N25
\Ra_add[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Ra_add[0]~feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Ra_add(0));

-- Location: LCCOMB_X14_Y21_N12
\instr_mem_inst|mem~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~2_combout\ = (!PC_q(2) & (!PC_q(3) & !PC_q(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(2),
	datab => PC_q(3),
	datad => PC_q(4),
	combout => \instr_mem_inst|mem~2_combout\);

-- Location: LCCOMB_X14_Y21_N4
\instr_mem_inst|mem~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~3_combout\ = (!PC_q(0) & (PC_q(1) & \instr_mem_inst|mem~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(0),
	datac => PC_q(1),
	datad => \instr_mem_inst|mem~2_combout\,
	combout => \instr_mem_inst|mem~3_combout\);

-- Location: FF_X14_Y21_N5
\instr_mem_inst|instr[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(10));

-- Location: LCCOMB_X14_Y21_N26
\IF_ID_IR~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~1_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datac => \instr_mem_inst|instr\(10),
	combout => \IF_ID_IR~1_combout\);

-- Location: FF_X14_Y21_N27
\IF_ID_IR[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(10));

-- Location: FF_X14_Y21_N13
\Ra_add[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_IR(10),
	sload => VCC,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Ra_add(1));

-- Location: LCCOMB_X11_Y21_N14
\reg_mem_inst|Mux14~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux14~0_combout\ = Ra_add(1) $ (Ra_add(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => Ra_add(1),
	datad => Ra_add(0),
	combout => \reg_mem_inst|Mux14~0_combout\);

-- Location: LCCOMB_X15_Y21_N28
\instr_mem_inst|mem~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~4_combout\ = (!PC_q(3) & (!PC_q(2) & (PC_q(1) $ (PC_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(1),
	datab => PC_q(3),
	datac => PC_q(2),
	datad => PC_q(0),
	combout => \instr_mem_inst|mem~4_combout\);

-- Location: LCCOMB_X15_Y21_N10
\instr_mem_inst|mem~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~5_combout\ = (!PC_q(4) & \instr_mem_inst|mem~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => PC_q(4),
	datad => \instr_mem_inst|mem~4_combout\,
	combout => \instr_mem_inst|mem~5_combout\);

-- Location: FF_X15_Y21_N11
\instr_mem_inst|instr[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(11));

-- Location: LCCOMB_X15_Y21_N12
\IF_ID_IR~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~2_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \instr_mem_inst|instr\(11),
	combout => \IF_ID_IR~2_combout\);

-- Location: FF_X15_Y21_N13
\IF_ID_IR[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(11));

-- Location: FF_X11_Y21_N17
\Ra_add[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_IR(11),
	sload => VCC,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Ra_add(2));

-- Location: LCCOMB_X11_Y21_N30
\reg_mem_inst|Mux13~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux13~0_combout\ = Ra_add(2) $ (((Ra_add(1) & Ra_add(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Ra_add(1),
	datab => Ra_add(2),
	datad => Ra_add(0),
	combout => \reg_mem_inst|Mux13~0_combout\);

-- Location: LCCOMB_X11_Y21_N16
\reg_mem_inst|Mux12~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux12~0_combout\ = (Ra_add(1) & (Ra_add(2) & Ra_add(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Ra_add(1),
	datac => Ra_add(2),
	datad => Ra_add(0),
	combout => \reg_mem_inst|Mux12~0_combout\);

-- Location: LCCOMB_X14_Y21_N6
\instr_mem_inst|mem~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~6_combout\ = (PC_q(0) & (!PC_q(1) & \instr_mem_inst|mem~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(0),
	datac => PC_q(1),
	datad => \instr_mem_inst|mem~2_combout\,
	combout => \instr_mem_inst|mem~6_combout\);

-- Location: FF_X14_Y21_N7
\instr_mem_inst|instr[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(6));

-- Location: LCCOMB_X16_Y21_N6
\IF_ID_IR~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~3_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \instr_mem_inst|instr\(6),
	combout => \IF_ID_IR~3_combout\);

-- Location: FF_X16_Y21_N7
\IF_ID_IR[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(5));

-- Location: LCCOMB_X14_Y21_N0
\instr_mem_inst|mem~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~7_combout\ = (!PC_q(3) & (PC_q(1) $ (((!PC_q(0) & PC_q(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(0),
	datab => PC_q(1),
	datac => PC_q(3),
	datad => PC_q(2),
	combout => \instr_mem_inst|mem~7_combout\);

-- Location: LCCOMB_X14_Y21_N8
\instr_mem_inst|mem~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~8_combout\ = (!PC_q(4) & \instr_mem_inst|mem~7_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => PC_q(4),
	datad => \instr_mem_inst|mem~7_combout\,
	combout => \instr_mem_inst|mem~8_combout\);

-- Location: FF_X14_Y21_N9
\instr_mem_inst|instr[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(14));

-- Location: LCCOMB_X17_Y21_N22
\IF_ID_IR~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~4_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \instr_mem_inst|instr\(14),
	combout => \IF_ID_IR~4_combout\);

-- Location: FF_X17_Y21_N23
\IF_ID_IR[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(14));

-- Location: LCCOMB_X15_Y21_N24
\instr_mem_inst|mem~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~11_combout\ = (!PC_q(3) & ((PC_q(2) & (PC_q(1))) # (!PC_q(2) & ((PC_q(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(2),
	datab => PC_q(3),
	datac => PC_q(1),
	datad => PC_q(0),
	combout => \instr_mem_inst|mem~11_combout\);

-- Location: LCCOMB_X16_Y21_N24
\instr_mem_inst|mem~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~12_combout\ = (!PC_q(4) & \instr_mem_inst|mem~11_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => PC_q(4),
	datad => \instr_mem_inst|mem~11_combout\,
	combout => \instr_mem_inst|mem~12_combout\);

-- Location: FF_X16_Y21_N25
\instr_mem_inst|instr[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(12));

-- Location: LCCOMB_X17_Y21_N14
\IF_ID_IR~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~6_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \instr_mem_inst|instr\(12),
	combout => \IF_ID_IR~6_combout\);

-- Location: FF_X17_Y21_N15
\IF_ID_IR[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(12));

-- Location: LCCOMB_X15_Y21_N2
\instr_mem_inst|mem~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~9_combout\ = (PC_q(3)) # (PC_q(1) $ (((PC_q(2) & PC_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(1),
	datab => PC_q(3),
	datac => PC_q(2),
	datad => PC_q(0),
	combout => \instr_mem_inst|mem~9_combout\);

-- Location: LCCOMB_X15_Y21_N4
\instr_mem_inst|mem~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~10_combout\ = (!PC_q(4) & !\instr_mem_inst|mem~9_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => PC_q(4),
	datad => \instr_mem_inst|mem~9_combout\,
	combout => \instr_mem_inst|mem~10_combout\);

-- Location: FF_X15_Y21_N5
\instr_mem_inst|instr[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(13));

-- Location: LCCOMB_X17_Y21_N16
\IF_ID_IR~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~5_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \instr_mem_inst|instr\(13),
	combout => \IF_ID_IR~5_combout\);

-- Location: FF_X17_Y21_N17
\IF_ID_IR[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(13));

-- Location: LCCOMB_X17_Y21_N24
\Rb_add[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rb_add[0]~0_combout\ = (!\reset~input_o\ & ((IF_ID_IR(14) & ((!IF_ID_IR(13)) # (!IF_ID_IR(12)))) # (!IF_ID_IR(14) & ((IF_ID_IR(13))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => IF_ID_IR(14),
	datac => IF_ID_IR(12),
	datad => IF_ID_IR(13),
	combout => \Rb_add[0]~0_combout\);

-- Location: LCCOMB_X16_Y21_N8
\Rb_add[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rb_add[0]~1_combout\ = (\Rb_add[0]~0_combout\ & (IF_ID_IR(5))) # (!\Rb_add[0]~0_combout\ & ((Rb_add(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => IF_ID_IR(5),
	datac => Rb_add(0),
	datad => \Rb_add[0]~0_combout\,
	combout => \Rb_add[0]~1_combout\);

-- Location: FF_X16_Y21_N9
\Rb_add[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Rb_add[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Rb_add(0));

-- Location: LCCOMB_X16_Y21_N10
\instr_mem_inst|mem~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~13_combout\ = (PC_q(3)) # ((PC_q(0) & (PC_q(2) $ (!PC_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(3),
	datab => PC_q(2),
	datac => PC_q(1),
	datad => PC_q(0),
	combout => \instr_mem_inst|mem~13_combout\);

-- Location: LCCOMB_X16_Y21_N18
\instr_mem_inst|mem~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~14_combout\ = (!PC_q(4) & !\instr_mem_inst|mem~13_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => PC_q(4),
	datad => \instr_mem_inst|mem~13_combout\,
	combout => \instr_mem_inst|mem~14_combout\);

-- Location: FF_X16_Y21_N19
\instr_mem_inst|instr[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(7));

-- Location: LCCOMB_X16_Y21_N12
\IF_ID_IR~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~7_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \instr_mem_inst|instr\(7),
	combout => \IF_ID_IR~7_combout\);

-- Location: FF_X16_Y21_N13
\IF_ID_IR[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(7));

-- Location: LCCOMB_X16_Y21_N26
\Rb_add[1]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rb_add[1]~feeder_combout\ = IF_ID_IR(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_IR(7),
	combout => \Rb_add[1]~feeder_combout\);

-- Location: LCCOMB_X17_Y21_N12
\Rb_add[1]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rb_add[1]~2_combout\ = (!\reset~input_o\ & ((IF_ID_IR(14) & ((!IF_ID_IR(13)) # (!IF_ID_IR(12)))) # (!IF_ID_IR(14) & ((IF_ID_IR(13))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => IF_ID_IR(12),
	datac => IF_ID_IR(14),
	datad => IF_ID_IR(13),
	combout => \Rb_add[1]~2_combout\);

-- Location: FF_X16_Y21_N27
\Rb_add[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Rb_add[1]~feeder_combout\,
	ena => \Rb_add[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Rb_add(1));

-- Location: LCCOMB_X16_Y21_N28
\reg_mem_inst|Mux30~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux30~0_combout\ = Rb_add(0) $ (Rb_add(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => Rb_add(0),
	datac => Rb_add(1),
	combout => \reg_mem_inst|Mux30~0_combout\);

-- Location: LCCOMB_X15_Y21_N14
\instr_mem_inst|mem~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~15_combout\ = (!PC_q(3) & (PC_q(0) & (PC_q(2) $ (!PC_q(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(2),
	datab => PC_q(3),
	datac => PC_q(1),
	datad => PC_q(0),
	combout => \instr_mem_inst|mem~15_combout\);

-- Location: LCCOMB_X16_Y21_N20
\instr_mem_inst|mem~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~16_combout\ = (!PC_q(4) & \instr_mem_inst|mem~15_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => PC_q(4),
	datad => \instr_mem_inst|mem~15_combout\,
	combout => \instr_mem_inst|mem~16_combout\);

-- Location: FF_X16_Y21_N21
\instr_mem_inst|instr[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(8));

-- Location: LCCOMB_X16_Y21_N22
\IF_ID_IR~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~8_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => \instr_mem_inst|instr\(8),
	combout => \IF_ID_IR~8_combout\);

-- Location: FF_X16_Y21_N23
\IF_ID_IR[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(8));

-- Location: FF_X16_Y21_N31
\Rb_add[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_IR(8),
	sload => VCC,
	ena => \Rb_add[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Rb_add(2));

-- Location: LCCOMB_X16_Y21_N4
\reg_mem_inst|Mux29~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux29~0_combout\ = Rb_add(2) $ (((Rb_add(0) & Rb_add(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Rb_add(2),
	datab => Rb_add(0),
	datac => Rb_add(1),
	combout => \reg_mem_inst|Mux29~0_combout\);

-- Location: LCCOMB_X16_Y21_N30
\reg_mem_inst|Mux28~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux28~0_combout\ = (Rb_add(1) & (Rb_add(0) & Rb_add(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Rb_add(1),
	datab => Rb_add(0),
	datac => Rb_add(2),
	combout => \reg_mem_inst|Mux28~0_combout\);

-- Location: LCCOMB_X17_Y21_N28
\Rc_add[0]~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rc_add[0]~1_combout\ = (!\reset~input_o\ & ((IF_ID_IR(14) & ((!IF_ID_IR(12)))) # (!IF_ID_IR(14) & (IF_ID_IR(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => IF_ID_IR(13),
	datac => IF_ID_IR(12),
	datad => IF_ID_IR(14),
	combout => \Rc_add[0]~1_combout\);

-- Location: LCCOMB_X17_Y21_N0
\Rc_add[0]~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rc_add[0]~0_combout\ = (!\reset~input_o\ & ((IF_ID_IR(14) & ((!IF_ID_IR(12)))) # (!IF_ID_IR(14) & (IF_ID_IR(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datab => IF_ID_IR(13),
	datac => IF_ID_IR(12),
	datad => IF_ID_IR(14),
	combout => \Rc_add[0]~0_combout\);

-- Location: LCCOMB_X17_Y21_N20
\Rc_add[0]~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \Rc_add[0]~2_combout\ = (IF_ID_IR(3) & ((\Rc_add[0]~0_combout\) # ((!\Rc_add[0]~1_combout\ & Rc_add(0))))) # (!IF_ID_IR(3) & (!\Rc_add[0]~1_combout\ & (Rc_add(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => IF_ID_IR(3),
	datab => \Rc_add[0]~1_combout\,
	datac => Rc_add(0),
	datad => \Rc_add[0]~0_combout\,
	combout => \Rc_add[0]~2_combout\);

-- Location: FF_X17_Y21_N21
\Rc_add[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Rc_add[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Rc_add(0));

-- Location: LCCOMB_X14_Y21_N22
\instr_mem_inst|mem~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \instr_mem_inst|mem~17_combout\ = (!PC_q(3) & (!PC_q(4) & ((!PC_q(1)) # (!PC_q(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => PC_q(0),
	datab => PC_q(3),
	datac => PC_q(1),
	datad => PC_q(4),
	combout => \instr_mem_inst|mem~17_combout\);

-- Location: FF_X14_Y21_N23
\instr_mem_inst|instr[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \instr_mem_inst|mem~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \instr_mem_inst|instr\(4));

-- Location: LCCOMB_X17_Y21_N26
\IF_ID_IR~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_IR~9_combout\ = (!\reset~input_o\ & \instr_mem_inst|instr\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => \instr_mem_inst|instr\(4),
	combout => \IF_ID_IR~9_combout\);

-- Location: FF_X17_Y21_N27
\IF_ID_IR[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_IR~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_IR(4));

-- Location: FF_X17_Y21_N11
\Rc_add[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_IR(4),
	sload => VCC,
	ena => \Rc_add[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Rc_add(1));

-- Location: LCCOMB_X17_Y21_N6
\reg_mem_inst|Mux46~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux46~0_combout\ = Rc_add(0) $ (Rc_add(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => Rc_add(0),
	datad => Rc_add(1),
	combout => \reg_mem_inst|Mux46~0_combout\);

-- Location: FF_X17_Y21_N5
\Rc_add[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_IR(5),
	sload => VCC,
	ena => \Rc_add[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => Rc_add(2));

-- Location: LCCOMB_X17_Y21_N10
\reg_mem_inst|Mux45~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux45~0_combout\ = Rc_add(2) $ (((Rc_add(0) & Rc_add(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110001101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Rc_add(0),
	datab => Rc_add(2),
	datac => Rc_add(1),
	combout => \reg_mem_inst|Mux45~0_combout\);

-- Location: LCCOMB_X17_Y21_N4
\reg_mem_inst|Mux44~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \reg_mem_inst|Mux44~0_combout\ = (Rc_add(0) & (Rc_add(2) & Rc_add(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => Rc_add(0),
	datac => Rc_add(2),
	datad => Rc_add(1),
	combout => \reg_mem_inst|Mux44~0_combout\);

-- Location: LCCOMB_X11_Y21_N28
\IF_ID_PC~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~0_combout\ = (!\reset~input_o\ & IF_ID_IR(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => IF_ID_IR(3),
	combout => \IF_ID_PC~0_combout\);

-- Location: FF_X11_Y21_N29
\IF_ID_PC[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(3));

-- Location: LCCOMB_X11_Y21_N20
\im_instrA[3]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[3]~reg0feeder_combout\ = IF_ID_PC(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(3),
	combout => \im_instrA[3]~reg0feeder_combout\);

-- Location: FF_X11_Y21_N21
\im_instrA[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[3]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[3]~reg0_q\);

-- Location: LCCOMB_X16_Y21_N16
\IF_ID_PC~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~1_combout\ = (!\reset~input_o\ & IF_ID_IR(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datac => IF_ID_IR(4),
	combout => \IF_ID_PC~1_combout\);

-- Location: FF_X16_Y21_N17
\IF_ID_PC[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(4));

-- Location: LCCOMB_X18_Y21_N0
\im_instrA[4]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[4]~reg0feeder_combout\ = IF_ID_PC(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(4),
	combout => \im_instrA[4]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N1
\im_instrA[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[4]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[4]~reg0_q\);

-- Location: LCCOMB_X17_Y21_N30
\IF_ID_PC~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~2_combout\ = (!\reset~input_o\ & IF_ID_IR(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \reset~input_o\,
	datac => IF_ID_IR(5),
	combout => \IF_ID_PC~2_combout\);

-- Location: FF_X17_Y21_N31
\IF_ID_PC[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(5));

-- Location: LCCOMB_X18_Y21_N2
\im_instrA[5]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[5]~reg0feeder_combout\ = IF_ID_PC(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(5),
	combout => \im_instrA[5]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N3
\im_instrA[5]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[5]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[5]~reg0_q\);

-- Location: LCCOMB_X18_Y21_N8
\im_instrA[6]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[6]~reg0feeder_combout\ = IF_ID_PC(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(5),
	combout => \im_instrA[6]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N9
\im_instrA[6]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[6]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[6]~reg0_q\);

-- Location: LCCOMB_X18_Y21_N26
\IF_ID_PC~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~3_combout\ = (!\reset~input_o\ & IF_ID_IR(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => IF_ID_IR(7),
	combout => \IF_ID_PC~3_combout\);

-- Location: FF_X18_Y21_N27
\IF_ID_PC[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(7));

-- Location: FF_X18_Y21_N23
\im_instrA[7]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_PC(7),
	sload => VCC,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[7]~reg0_q\);

-- Location: LCCOMB_X16_Y21_N14
\IF_ID_PC~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~4_combout\ = (!\reset~input_o\ & IF_ID_IR(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datac => IF_ID_IR(8),
	combout => \IF_ID_PC~4_combout\);

-- Location: FF_X16_Y21_N15
\IF_ID_PC[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(8));

-- Location: LCCOMB_X18_Y21_N24
\im_instrA[8]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[8]~reg0feeder_combout\ = IF_ID_PC(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(8),
	combout => \im_instrA[8]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N25
\im_instrA[8]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[8]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[8]~reg0_q\);

-- Location: LCCOMB_X11_Y21_N26
\im_instrA[9]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[9]~reg0feeder_combout\ = IF_ID_PC(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(3),
	combout => \im_instrA[9]~reg0feeder_combout\);

-- Location: FF_X11_Y21_N27
\im_instrA[9]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[9]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[9]~reg0_q\);

-- Location: LCCOMB_X11_Y21_N18
\IF_ID_PC~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~5_combout\ = (!\reset~input_o\ & IF_ID_IR(10))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datad => IF_ID_IR(10),
	combout => \IF_ID_PC~5_combout\);

-- Location: FF_X11_Y21_N19
\IF_ID_PC[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(10));

-- Location: LCCOMB_X11_Y21_N12
\im_instrA[10]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[10]~reg0feeder_combout\ = IF_ID_PC(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(10),
	combout => \im_instrA[10]~reg0feeder_combout\);

-- Location: FF_X11_Y21_N13
\im_instrA[10]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[10]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[10]~reg0_q\);

-- Location: LCCOMB_X11_Y21_N8
\IF_ID_PC~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~6_combout\ = (!\reset~input_o\ & IF_ID_IR(11))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \reset~input_o\,
	datac => IF_ID_IR(11),
	combout => \IF_ID_PC~6_combout\);

-- Location: FF_X11_Y21_N9
\IF_ID_PC[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(11));

-- Location: FF_X11_Y21_N31
\im_instrA[11]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => IF_ID_PC(11),
	sload => VCC,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[11]~reg0_q\);

-- Location: LCCOMB_X17_Y21_N18
\IF_ID_PC~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~7_combout\ = (!\reset~input_o\ & IF_ID_IR(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => IF_ID_IR(12),
	combout => \IF_ID_PC~7_combout\);

-- Location: FF_X17_Y21_N19
\IF_ID_PC[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(12));

-- Location: LCCOMB_X18_Y21_N30
\im_instrA[12]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[12]~reg0feeder_combout\ = IF_ID_PC(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(12),
	combout => \im_instrA[12]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N31
\im_instrA[12]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[12]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[12]~reg0_q\);

-- Location: LCCOMB_X17_Y21_N8
\IF_ID_PC~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~8_combout\ = (!\reset~input_o\ & IF_ID_IR(13))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => IF_ID_IR(13),
	combout => \IF_ID_PC~8_combout\);

-- Location: FF_X17_Y21_N9
\IF_ID_PC[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(13));

-- Location: LCCOMB_X18_Y21_N16
\im_instrA[13]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[13]~reg0feeder_combout\ = IF_ID_PC(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(13),
	combout => \im_instrA[13]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N17
\im_instrA[13]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[13]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[13]~reg0_q\);

-- Location: LCCOMB_X17_Y21_N2
\IF_ID_PC~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \IF_ID_PC~9_combout\ = (!\reset~input_o\ & IF_ID_IR(14))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \reset~input_o\,
	datad => IF_ID_IR(14),
	combout => \IF_ID_PC~9_combout\);

-- Location: FF_X17_Y21_N3
\IF_ID_PC[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \IF_ID_PC~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => IF_ID_PC(14));

-- Location: LCCOMB_X18_Y21_N10
\im_instrA[14]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \im_instrA[14]~reg0feeder_combout\ = IF_ID_PC(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => IF_ID_PC(14),
	combout => \im_instrA[14]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N11
\im_instrA[14]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \im_instrA[14]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \im_instrA[14]~reg0_q\);

-- Location: LCCOMB_X11_Y21_N22
\pc[0]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pc[0]~reg0feeder_combout\ = PC_q(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => PC_q(0),
	combout => \pc[0]~reg0feeder_combout\);

-- Location: FF_X11_Y21_N23
\pc[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \pc[0]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pc[0]~reg0_q\);

-- Location: FF_X14_Y21_N31
\pc[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => PC_q(1),
	sload => VCC,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pc[1]~reg0_q\);

-- Location: LCCOMB_X18_Y21_N4
\pc[2]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pc[2]~reg0feeder_combout\ = PC_q(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => PC_q(2),
	combout => \pc[2]~reg0feeder_combout\);

-- Location: FF_X18_Y21_N5
\pc[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \pc[2]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pc[2]~reg0_q\);

-- Location: FF_X14_Y21_N17
\pc[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => PC_q(3),
	sload => VCC,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pc[3]~reg0_q\);

-- Location: LCCOMB_X14_Y21_N2
\pc[4]~reg0feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \pc[4]~reg0feeder_combout\ = PC_q(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => PC_q(4),
	combout => \pc[4]~reg0feeder_combout\);

-- Location: FF_X14_Y21_N3
\pc[4]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \pc[4]~reg0feeder_combout\,
	ena => \ALT_INV_reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \pc[4]~reg0_q\);

-- Location: UNVM_X0_Y11_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X10_Y24_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

ww_rf_debug0(0) <= \rf_debug0[0]~output_o\;

ww_rf_debug0(1) <= \rf_debug0[1]~output_o\;

ww_rf_debug0(2) <= \rf_debug0[2]~output_o\;

ww_rf_debug0(3) <= \rf_debug0[3]~output_o\;

ww_rf_debug0(4) <= \rf_debug0[4]~output_o\;

ww_rf_debug0(5) <= \rf_debug0[5]~output_o\;

ww_rf_debug0(6) <= \rf_debug0[6]~output_o\;

ww_rf_debug0(7) <= \rf_debug0[7]~output_o\;

ww_rf_debug0(8) <= \rf_debug0[8]~output_o\;

ww_rf_debug0(9) <= \rf_debug0[9]~output_o\;

ww_rf_debug0(10) <= \rf_debug0[10]~output_o\;

ww_rf_debug0(11) <= \rf_debug0[11]~output_o\;

ww_rf_debug0(12) <= \rf_debug0[12]~output_o\;

ww_rf_debug0(13) <= \rf_debug0[13]~output_o\;

ww_rf_debug0(14) <= \rf_debug0[14]~output_o\;

ww_rf_debug0(15) <= \rf_debug0[15]~output_o\;

ww_rf_debug1(0) <= \rf_debug1[0]~output_o\;

ww_rf_debug1(1) <= \rf_debug1[1]~output_o\;

ww_rf_debug1(2) <= \rf_debug1[2]~output_o\;

ww_rf_debug1(3) <= \rf_debug1[3]~output_o\;

ww_rf_debug1(4) <= \rf_debug1[4]~output_o\;

ww_rf_debug1(5) <= \rf_debug1[5]~output_o\;

ww_rf_debug1(6) <= \rf_debug1[6]~output_o\;

ww_rf_debug1(7) <= \rf_debug1[7]~output_o\;

ww_rf_debug1(8) <= \rf_debug1[8]~output_o\;

ww_rf_debug1(9) <= \rf_debug1[9]~output_o\;

ww_rf_debug1(10) <= \rf_debug1[10]~output_o\;

ww_rf_debug1(11) <= \rf_debug1[11]~output_o\;

ww_rf_debug1(12) <= \rf_debug1[12]~output_o\;

ww_rf_debug1(13) <= \rf_debug1[13]~output_o\;

ww_rf_debug1(14) <= \rf_debug1[14]~output_o\;

ww_rf_debug1(15) <= \rf_debug1[15]~output_o\;

ww_rf_debug2(0) <= \rf_debug2[0]~output_o\;

ww_rf_debug2(1) <= \rf_debug2[1]~output_o\;

ww_rf_debug2(2) <= \rf_debug2[2]~output_o\;

ww_rf_debug2(3) <= \rf_debug2[3]~output_o\;

ww_rf_debug2(4) <= \rf_debug2[4]~output_o\;

ww_rf_debug2(5) <= \rf_debug2[5]~output_o\;

ww_rf_debug2(6) <= \rf_debug2[6]~output_o\;

ww_rf_debug2(7) <= \rf_debug2[7]~output_o\;

ww_rf_debug2(8) <= \rf_debug2[8]~output_o\;

ww_rf_debug2(9) <= \rf_debug2[9]~output_o\;

ww_rf_debug2(10) <= \rf_debug2[10]~output_o\;

ww_rf_debug2(11) <= \rf_debug2[11]~output_o\;

ww_rf_debug2(12) <= \rf_debug2[12]~output_o\;

ww_rf_debug2(13) <= \rf_debug2[13]~output_o\;

ww_rf_debug2(14) <= \rf_debug2[14]~output_o\;

ww_rf_debug2(15) <= \rf_debug2[15]~output_o\;

ww_im_instrA(0) <= \im_instrA[0]~output_o\;

ww_im_instrA(1) <= \im_instrA[1]~output_o\;

ww_im_instrA(2) <= \im_instrA[2]~output_o\;

ww_im_instrA(3) <= \im_instrA[3]~output_o\;

ww_im_instrA(4) <= \im_instrA[4]~output_o\;

ww_im_instrA(5) <= \im_instrA[5]~output_o\;

ww_im_instrA(6) <= \im_instrA[6]~output_o\;

ww_im_instrA(7) <= \im_instrA[7]~output_o\;

ww_im_instrA(8) <= \im_instrA[8]~output_o\;

ww_im_instrA(9) <= \im_instrA[9]~output_o\;

ww_im_instrA(10) <= \im_instrA[10]~output_o\;

ww_im_instrA(11) <= \im_instrA[11]~output_o\;

ww_im_instrA(12) <= \im_instrA[12]~output_o\;

ww_im_instrA(13) <= \im_instrA[13]~output_o\;

ww_im_instrA(14) <= \im_instrA[14]~output_o\;

ww_im_instrA(15) <= \im_instrA[15]~output_o\;

ww_alu_answer(0) <= \alu_answer[0]~output_o\;

ww_alu_answer(1) <= \alu_answer[1]~output_o\;

ww_alu_answer(2) <= \alu_answer[2]~output_o\;

ww_alu_answer(3) <= \alu_answer[3]~output_o\;

ww_alu_answer(4) <= \alu_answer[4]~output_o\;

ww_alu_answer(5) <= \alu_answer[5]~output_o\;

ww_alu_answer(6) <= \alu_answer[6]~output_o\;

ww_alu_answer(7) <= \alu_answer[7]~output_o\;

ww_alu_answer(8) <= \alu_answer[8]~output_o\;

ww_alu_answer(9) <= \alu_answer[9]~output_o\;

ww_alu_answer(10) <= \alu_answer[10]~output_o\;

ww_alu_answer(11) <= \alu_answer[11]~output_o\;

ww_alu_answer(12) <= \alu_answer[12]~output_o\;

ww_alu_answer(13) <= \alu_answer[13]~output_o\;

ww_alu_answer(14) <= \alu_answer[14]~output_o\;

ww_alu_answer(15) <= \alu_answer[15]~output_o\;

ww_pc(0) <= \pc[0]~output_o\;

ww_pc(1) <= \pc[1]~output_o\;

ww_pc(2) <= \pc[2]~output_o\;

ww_pc(3) <= \pc[3]~output_o\;

ww_pc(4) <= \pc[4]~output_o\;

ww_dm_debugA(0) <= \dm_debugA[0]~output_o\;

ww_dm_debugA(1) <= \dm_debugA[1]~output_o\;

ww_dm_debugA(2) <= \dm_debugA[2]~output_o\;

ww_dm_debugA(3) <= \dm_debugA[3]~output_o\;

ww_dm_debugA(4) <= \dm_debugA[4]~output_o\;

ww_dm_debugA(5) <= \dm_debugA[5]~output_o\;

ww_dm_debugA(6) <= \dm_debugA[6]~output_o\;

ww_dm_debugA(7) <= \dm_debugA[7]~output_o\;

ww_dm_debugA(8) <= \dm_debugA[8]~output_o\;

ww_dm_debugA(9) <= \dm_debugA[9]~output_o\;

ww_dm_debugA(10) <= \dm_debugA[10]~output_o\;

ww_dm_debugA(11) <= \dm_debugA[11]~output_o\;

ww_dm_debugA(12) <= \dm_debugA[12]~output_o\;

ww_dm_debugA(13) <= \dm_debugA[13]~output_o\;

ww_dm_debugA(14) <= \dm_debugA[14]~output_o\;

ww_dm_debugA(15) <= \dm_debugA[15]~output_o\;

ww_dm_debugB(0) <= \dm_debugB[0]~output_o\;

ww_dm_debugB(1) <= \dm_debugB[1]~output_o\;

ww_dm_debugB(2) <= \dm_debugB[2]~output_o\;

ww_dm_debugB(3) <= \dm_debugB[3]~output_o\;

ww_dm_debugB(4) <= \dm_debugB[4]~output_o\;

ww_dm_debugB(5) <= \dm_debugB[5]~output_o\;

ww_dm_debugB(6) <= \dm_debugB[6]~output_o\;

ww_dm_debugB(7) <= \dm_debugB[7]~output_o\;

ww_dm_debugB(8) <= \dm_debugB[8]~output_o\;

ww_dm_debugB(9) <= \dm_debugB[9]~output_o\;

ww_dm_debugB(10) <= \dm_debugB[10]~output_o\;

ww_dm_debugB(11) <= \dm_debugB[11]~output_o\;

ww_dm_debugB(12) <= \dm_debugB[12]~output_o\;

ww_dm_debugB(13) <= \dm_debugB[13]~output_o\;

ww_dm_debugB(14) <= \dm_debugB[14]~output_o\;

ww_dm_debugB(15) <= \dm_debugB[15]~output_o\;
END structure;


