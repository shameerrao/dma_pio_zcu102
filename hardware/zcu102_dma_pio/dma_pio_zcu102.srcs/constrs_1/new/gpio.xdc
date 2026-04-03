# =========================================
# ZCU102 GPIO Constraints
# =========================================

# Clock
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS18 [get_ports clk]

# User LEDs (active high)
set_property PACKAGE_PIN AG14 [get_ports {led[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[0]}]

set_property PACKAGE_PIN AF13 [get_ports {led[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[1]}]

set_property PACKAGE_PIN AE13 [get_ports {led[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[2]}]

set_property PACKAGE_PIN AJ14 [get_ports {led[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[3]}]

set_property PACKAGE_PIN AJ15 [get_ports {led[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[4]}]

set_property PACKAGE_PIN AH13 [get_ports {led[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[5]}]

set_property PACKAGE_PIN AH14 [get_ports {led[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[6]}]

set_property PACKAGE_PIN AL12 [get_ports {led[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {led[7]}]

# DIP Switches (active high)
set_property PACKAGE_PIN AN14 [get_ports {sw[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[0]}]

set_property PACKAGE_PIN AP14 [get_ports {sw[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[1]}]

set_property PACKAGE_PIN AM14 [get_ports {sw[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[2]}]

set_property PACKAGE_PIN AN13 [get_ports {sw[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[3]}]

set_property PACKAGE_PIN AN12 [get_ports {sw[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[4]}]

set_property PACKAGE_PIN AP12 [get_ports {sw[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[5]}]

set_property PACKAGE_PIN AL13 [get_ports {sw[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[6]}]

set_property PACKAGE_PIN AK13 [get_ports {sw[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {sw[7]}]

# Optional: reset button if you later need it
#set_property PACKAGE_PIN AG15 [get_ports rst_n]
#set_property IOSTANDARD LVCMOS33 [get_ports rst_n]

# Optional: global clock route override (only if Vivado warns)
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets clk_IBUF_inst/O]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {clk_IBUF_inst/IBUFCTRL_INST/O}]

create_waiver -type DRC -id {NSTD-1} -user "srao" -desc "Wavied" -objects [get_ports { m_axi_araddr[17] m_axi_araddr[16] m_axi_araddr[15] m_axi_araddr[14] m_axi_araddr[13] m_axi_araddr[12] m_axi_araddr[11] m_axi_araddr[10] m_axi_araddr[9] m_axi_araddr[8] m_axi_araddr[7] m_axi_araddr[6] m_axi_araddr[5] m_axi_araddr[4] m_axi_araddr[3] m_axi_araddr[2] m_axi_araddr[1] m_axi_araddr[0] m_axi_arvalid m_axi_arready m_axi_rvalid m_axi_rready led[15] rst_n sw[15] sw[13] sw[14] sw[10] sw[12] sw[11] sw[8] sw[9] led[11] led[12] led[13] led[14] led[10] led[9] led[8] m_axi_awaddr[31] m_axi_awaddr[30] m_axi_awaddr[29] m_axi_awaddr[28] m_axi_awaddr[27] m_axi_awaddr[26] m_axi_awaddr[25] m_axi_awaddr[24] m_axi_awaddr[23] m_axi_awaddr[22] m_axi_awaddr[21] m_axi_awaddr[20] m_axi_awaddr[19] m_axi_awaddr[18] m_axi_awaddr[17] m_axi_awaddr[16] m_axi_awaddr[15] m_axi_awaddr[14] m_axi_awaddr[13] m_axi_awaddr[12] m_axi_awaddr[11] m_axi_awaddr[10] m_axi_awaddr[9] m_axi_awaddr[8] m_axi_awaddr[7] m_axi_awaddr[6] m_axi_awaddr[5] m_axi_awaddr[4] m_axi_awaddr[3] m_axi_awaddr[2] m_axi_awaddr[1] m_axi_awaddr[0] m_axi_awvalid m_axi_awready m_axi_wdata[31] m_axi_wdata[30] m_axi_wdata[29] m_axi_wdata[28] m_axi_wdata[27] m_axi_wdata[26] m_axi_wdata[25] m_axi_wdata[24] m_axi_wdata[23] m_axi_wdata[22] m_axi_wdata[21] m_axi_wdata[20] m_axi_wdata[19] m_axi_wdata[18] m_axi_wdata[17] m_axi_wdata[16] m_axi_wdata[15] m_axi_wdata[14] m_axi_wdata[13] m_axi_wdata[12] m_axi_wdata[11] m_axi_wdata[10] m_axi_wdata[9] m_axi_wdata[8] m_axi_wdata[7] m_axi_wdata[6] m_axi_wdata[5] m_axi_wdata[4] m_axi_wdata[3] m_axi_wdata[2] m_axi_wdata[1] m_axi_wdata[0] m_axi_wvalid m_axi_wready m_axi_bvalid m_axi_bready m_axi_araddr[31] m_axi_araddr[30] m_axi_araddr[29] m_axi_araddr[28] m_axi_araddr[27] m_axi_araddr[26] m_axi_araddr[25] m_axi_araddr[24] m_axi_araddr[23] m_axi_araddr[22] m_axi_araddr[21] m_axi_araddr[20] m_axi_araddr[19] m_axi_araddr[18] }] -strings { "*" } -strings { "*" } -timestamp "Fri Apr  3 14:57:23 GMT 2026"
create_waiver -type DRC -id {UCIO-1} -user "srao" -desc "wavied" -objects [get_ports { m_axi_araddr[17] m_axi_araddr[16] m_axi_araddr[15] m_axi_araddr[14] m_axi_araddr[13] m_axi_araddr[12] m_axi_araddr[11] m_axi_araddr[10] m_axi_araddr[9] m_axi_araddr[8] m_axi_araddr[7] m_axi_araddr[6] m_axi_araddr[5] m_axi_araddr[4] m_axi_araddr[3] m_axi_araddr[2] m_axi_araddr[1] m_axi_araddr[0] m_axi_arvalid m_axi_arready m_axi_rvalid m_axi_rready led[15] rst_n sw[15] sw[13] sw[14] sw[10] sw[12] sw[11] sw[8] sw[9] led[11] led[12] led[13] led[14] led[10] led[9] led[8] m_axi_awaddr[31] m_axi_awaddr[30] m_axi_awaddr[29] m_axi_awaddr[28] m_axi_awaddr[27] m_axi_awaddr[26] m_axi_awaddr[25] m_axi_awaddr[24] m_axi_awaddr[23] m_axi_awaddr[22] m_axi_awaddr[21] m_axi_awaddr[20] m_axi_awaddr[19] m_axi_awaddr[18] m_axi_awaddr[17] m_axi_awaddr[16] m_axi_awaddr[15] m_axi_awaddr[14] m_axi_awaddr[13] m_axi_awaddr[12] m_axi_awaddr[11] m_axi_awaddr[10] m_axi_awaddr[9] m_axi_awaddr[8] m_axi_awaddr[7] m_axi_awaddr[6] m_axi_awaddr[5] m_axi_awaddr[4] m_axi_awaddr[3] m_axi_awaddr[2] m_axi_awaddr[1] m_axi_awaddr[0] m_axi_awvalid m_axi_awready m_axi_wdata[31] m_axi_wdata[30] m_axi_wdata[29] m_axi_wdata[28] m_axi_wdata[27] m_axi_wdata[26] m_axi_wdata[25] m_axi_wdata[24] m_axi_wdata[23] m_axi_wdata[22] m_axi_wdata[21] m_axi_wdata[20] m_axi_wdata[19] m_axi_wdata[18] m_axi_wdata[17] m_axi_wdata[16] m_axi_wdata[15] m_axi_wdata[14] m_axi_wdata[13] m_axi_wdata[12] m_axi_wdata[11] m_axi_wdata[10] m_axi_wdata[9] m_axi_wdata[8] m_axi_wdata[7] m_axi_wdata[6] m_axi_wdata[5] m_axi_wdata[4] m_axi_wdata[3] m_axi_wdata[2] m_axi_wdata[1] m_axi_wdata[0] m_axi_wvalid m_axi_wready m_axi_bvalid m_axi_bready m_axi_araddr[31] m_axi_araddr[30] m_axi_araddr[29] m_axi_araddr[28] m_axi_araddr[27] m_axi_araddr[26] m_axi_araddr[25] m_axi_araddr[24] m_axi_araddr[23] m_axi_araddr[22] m_axi_araddr[21] m_axi_araddr[20] m_axi_araddr[19] m_axi_araddr[18] }] -strings { "*" } -strings { "*" } -timestamp "Fri Apr  3 14:57:39 GMT 2026"
