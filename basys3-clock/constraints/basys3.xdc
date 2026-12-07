########
# Clock #
########
create_clock -name CLK -period 10 -waveform {0 5} [get_ports {CLK}]

################
# Input Delay  #
################
set_input_delay 0 -clock CLK -add_delay [get_ports {RESET TEST_MODE LOAD DATA_IN[*]}]

################
# Output Delay #
################
set_output_delay 0 -clock CLK -add_delay [get_ports {SSG_OF_BASYS3_OUT[*] anoda_out[*] SSG_OF_PMOD_SSD_OUT[*] catoda_out}]

###############################
# Pin Locations and Voltages  #
###############################

# Clock input - 100 MHz oscillator
set_property -dict { PACKAGE_PIN W5 IOSTANDARD LVCMOS33 } [get_ports {CLK}]

##########
# Inputs #
##########

# Push buttons
set_property -dict { PACKAGE_PIN U18 IOSTANDARD LVCMOS33 } [get_ports {RESET}]
set_property -dict { PACKAGE_PIN T18 IOSTANDARD LVCMOS33 } [get_ports {TEST_MODE}]
set_property -dict { PACKAGE_PIN W19 IOSTANDARD LVCMOS33 } [get_ports {LOAD}]

# DATA_IN[5:0] = value from switches SW0-SW5
# DATA_IN[7:6] = address bits from switches SW6-SW7
# Address map in your VHDL:
# DATA_IN[7:6] = 00 -> HOURS
# DATA_IN[7:6] = 01 -> MINUTES
# DATA_IN[7:6] = 10 -> SECONDS
# DATA_IN[7:6] = 11 -> not used / idle

set_property -dict { PACKAGE_PIN V17 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[0]}]
set_property -dict { PACKAGE_PIN V16 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[1]}]
set_property -dict { PACKAGE_PIN W16 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[2]}]
set_property -dict { PACKAGE_PIN W17 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[3]}]
set_property -dict { PACKAGE_PIN W15 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[4]}]
set_property -dict { PACKAGE_PIN V15 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[5]}]
set_property -dict { PACKAGE_PIN W14 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[6]}]
set_property -dict { PACKAGE_PIN W13 IOSTANDARD LVCMOS33 } [get_ports {DATA_IN[7]}]

##########
# Basys3 #
##########

# SSG_OF_BASYS3_OUT[6:0] -> CA CB CC CD CE CF CG
# [6]=CA, [5]=CB, [4]=CC, [3]=CD, [2]=CE, [1]=CF, [0]=CG

set_property -dict { PACKAGE_PIN W7 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[6]}]
set_property -dict { PACKAGE_PIN W6 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[5]}]
set_property -dict { PACKAGE_PIN U8 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[4]}]
set_property -dict { PACKAGE_PIN V8 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[3]}]
set_property -dict { PACKAGE_PIN U5 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[2]}]
set_property -dict { PACKAGE_PIN V5 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[1]}]
set_property -dict { PACKAGE_PIN U7 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_BASYS3_OUT[0]}]

# anoda_out[3:0] -> AN0 AN1 AN2 AN3
set_property -dict { PACKAGE_PIN U2 IOSTANDARD LVCMOS33 } [get_ports {anoda_out[0]}]
set_property -dict { PACKAGE_PIN U4 IOSTANDARD LVCMOS33 } [get_ports {anoda_out[1]}]
set_property -dict { PACKAGE_PIN V4 IOSTANDARD LVCMOS33 } [get_ports {anoda_out[2]}]
set_property -dict { PACKAGE_PIN W4 IOSTANDARD LVCMOS33 } [get_ports {anoda_out[3]}]

############
# PMOD SSD #
############

# SSG_OF_PMOD_SSD_OUT[6:0] -> AA AB AC AD AE AF AG
# [6]=AA, [5]=AB, [4]=AC, [3]=AD, [2]=AE, [1]=AF, [0]=AG

set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[6]}]
set_property -dict { PACKAGE_PIN A16 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[5]}]
set_property -dict { PACKAGE_PIN B15 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[4]}]
set_property -dict { PACKAGE_PIN B16 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[3]}]
set_property -dict { PACKAGE_PIN K17 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[2]}]
set_property -dict { PACKAGE_PIN M18 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[1]}]
set_property -dict { PACKAGE_PIN N17 IOSTANDARD LVCMOS33 } [get_ports {SSG_OF_PMOD_SSD_OUT[0]}]

# catoda_out -> C digit select on PMOD-SSD
set_property -dict { PACKAGE_PIN P18 IOSTANDARD LVCMOS33 } [get_ports {catoda_out}]

##########################
# Configuration Settings #
##########################
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
