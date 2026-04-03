// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
// Date        : Fri Mar 20 12:49:07 2026
// Host        : stile.lps.umd.edu running 64-bit Ubuntu 24.04.3 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/srao/Downloads/msu-lps-2026-main/dma_pio_zcu102/dma_pio_zcu102.gen/sources_1/bd/bd_dma_pio/ip/bd_dma_pio_blk_mem_gen_0_0/bd_dma_pio_blk_mem_gen_0_0_sim_netlist.v
// Design      : bd_dma_pio_blk_mem_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu9eg-ffvb1156-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_dma_pio_blk_mem_gen_0_0,blk_mem_gen_v8_4_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_11,Vivado 2025.1" *) 
(* NotValidForBitStream *)
module bd_dma_pio_blk_mem_gen_0_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     7.734465 mW" *) 
  (* C_FAMILY = "zynquplus" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "NONE" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynquplus" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  bd_dma_pio_blk_mem_gen_0_0_blk_mem_gen_v8_4_11 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2025.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
gydSV72FvW4hnoyUt6yZFJHfJqjRQWPUfYIuDKP0fpjrPOkLRbJGBr4Z9msYTvoIHRlYtXJ2YMY0
d1TIQb+FK4gKsTRru9wr397OxuFBsTRf4e+ZjpYZEdsnqYWcgMSzhN4yhPvO06GyZO15y/LKBxa8
3OKwxVlOLYXhv+sxdXg=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WHB6Zbfa5Qi47krP9T4L8UnPOlr881dWx7UcYaZfNGIQQM0gadcoXbhucIpRaUuyOKxv6yhKveRN
h0l+N9+KX6rbZ6+TRhP9JAMuPhlpI7T42QtRv5zx9+m3ct5S0NMszbFaK8zeTAYra5BGP7BHmtkr
MpKfLK5sFyaTE/A7ACtAace9MwFTHDZdl9uUs4aY6KJlm6GaypKduiqkNugukJp5vlFPX/ZapJqG
KMtMhI6grhcuYb1FJrwRZ4jW7hs9HxddSdGLzsZ0HsBcO/qaCPTst+ZA0YIQfd5ULlFmPqq39FfO
p1P+2hEH2n+LycbMj5cn4Dxfqv2R8eucM78R3w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
SmAzQA1VEuJXtJi5vXa2Jg7YvRqAJs6PX9HTZ1YqrJw4VfonBW3726gJ81BjlizpMkcf/Uk5sFIK
aPedVhEs4xCIZylz7gXYDshtytOA/pXUID2qV9nXr8qfI+FydSADUF3ScYDZmlkclFqlZrGq6DQ7
da3lJAzt2h/iR+cczrA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iAph5JWb/chMQpLPX1UoLjQDxN5l2I8McM/k2xN5wRht7HXoE6F5yV8luDjn3zkI6vnfUYo7BaI1
mogRRx+R3XcwxvhHr+lngh4+/YLVex1TFncl+kiUMAsu3M/FjFSiqGMVMdKTNLDqr35DuZJVyuiF
lTwXob/KkbQDJiJjBEoxbt+968rKRKRyJGcqIjm4mqRBdqMcgo3HOJFG74SFsWAQrxvXfBhdLSG3
OfoLfls9XDojBjp7G83k0h82g1eeWgBfydm/OcX9o48Pst93NvI4ua8WShZL8MCvRWYqWZrrjrWi
cfUjXAF5SDACjq1/OU6arz/Idz6/a7AP/jmexw==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BY49GZBxBT/gjZDPyaSWlti/sctckoR7jK6NuWdhnF9tiyNfVU7BqjjwxSnyMi0Uucv1BKHXC18h
8hQbFWnNtrq71ilURotXux7sssHlVJ2i1CsJWU18DOcBWxm2ai89uwvxDJh3TJkBJixB5KPvsDhL
lWOjTvZWPoR+Ixy+Tzo+U5Vx7z7SOakRwTrn3u7+c3vmCEBphE+HKeJExhBAoOEd0SXK5iwXaByW
D7Wb7zq6NNUmnCyaJ2BG9kGxLVsf+md7SlocuaFsYyaRZhwPyTucxIlz1tLYwcytKzx0ovoax3no
nYgzlzP/F0/PDWk9BqXgr/tuclc4EZYX0cf4ng==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2025.1-2029.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
qGnCvL35qO7cbUEKCL50yDv1UvezcqBz601zctKop1954QlcjemzZWZHg1zJ00nJaToNdH2S8AKX
n8hNJvbQ+x5HEGL5DoSU9m5qjXd8xxocnZ0yzuZX/dGCT8kDn3gWJR2Gz13pT+w2LQUno1fX+MsC
ehgwvjBBT6GeYjdxHi+aybQUP9AblSxX/z3vh857SGCPohEWvghOgORCHAe45YD+ZWnL62FLxMM2
c+Ozq/Au/Q4q1Yzlzcfv8Mnsvg7OqOeEamQHbuYOfdkJUuYqOwsskEWW348u7FXtsf8m7P3pZyyz
IWyTDAW4igGguMPLHfbtK/twZx8ScJQmOKzglg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hz+6K8+wh5/fukU4ZWNDXGsq6hreSVCSPP67nA6kUz9Vpjy4TtTnOrrl1BWY0ivEC7Ldyw8VI60A
VO/WPlt409LdAZdMZGsEZ1JuTZ0m9LPcgu9CPCyoMECctmd8LHE+otY6etTmYABB9syY61rk2hrv
RgbcyT/HCK9TzWxSm+XMqvx2nvagCLkMDPh/JZv51fj2zcKaBPnxsz8rnDipaeo0fEyVRC3Y1F/V
U3RmXojBjIumPHSJkQ537dENJEIA0Ra65u8EM/+ItUn1bcryLcIbKy1xGadrHmHdHRUoRcAodO2C
B48bNVeL0VnGg8P9ACIB04lMNzn5p6A1tPOb4Q==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
YDpb+UeT0rJ543Q8wCo2xSS3gpVAT+JoStgBlV5IMjJoUOWkiOPn691FGChmDi3BTq5NxC73KHHR
1galACCjeTGq6cv+0Zc2Ocm1oobdrnSPHp7TMDr5Zle8FX6WywJCiGdoWBODggZSlbOASIK/PVfY
cZM2z60M6RSvzsi3TnYHiKYHpju8THVoSgRd6r31GcbiSy9TjjARERXan0OVc79jGuAg90mmDEEq
91eqmn6NZ9yLI2fgBjFUZbtFCpmJ8WGxOL1h39niWnRK3ZXnk8jcpnZUlxLbYTPO0Z3vVr1zrvcn
RVQloU0OLqg7M95zSs7NtX5Vzvb6jGbMehWV+WMMyxWmxL2XOwsAwPSeX2dI2r77pioY7X6VzH7f
/JxMAnq9udra3WGPsUkD1G0CvPkCC3zdxjpVaflY37ztX9UONhKtzMQa8lJc1IL8GhXRY3R9Lg2c
HIeXSGkpNNuFDqKT6Khe/6Casq+SjFJq+IH9IUtz6RUZTkbFb0Xhgm2P

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Q+63zFEYw/LeMgxa7g8g79GGvSyIKDKD8RvvC4DHDQuGObf6n9OGZX4e17v/E/+EDEwUhsWQHFDI
Lp/aH+6fNRmhu9BEWVjxq2WRrQSl4eQjfIaSOXu2dlYh3JjRJwiUp4LteVh8RFAf5t5sRQO4dRIK
x+h28yliSgibaWEAv5FaJQ1EFbNwmgedAaSYjgf2A3afBUcBh5Uy9VHbW/zRzdhhJdsVNBjZYcFy
CVLOcf1toCRp8J4U5FlnFMOzFegUbdXFQhq2VmIhPRxWjrfTk6iR4BcMEN9UMij/5IHRAeBdksyD
CqEKsyFxosbI5KVMRZ1Ln75Zipn0JdsGekHkxg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DPUa5DLPYRWvbPnX0U412yoWvvvHyuq43DrYmDJGTK0cR5U4U6th8icYgizC1/hUAEzt19kM/hVa
zZh7bXSWACYLpcfhPY8dRTVGDZVjpbkraw0ceBryLP7jc6Jt5JdNw88tZtZpprCB7nQ25lUL82Hf
WTwL1ZqgGIvtfHhxO0JF5L5ES5giedwQ6u5ffXG3UB6ELcpQD1NvpW5lAz4mfXyvVDCAPZN581TF
tlAy79iKbPKlJ2zFn1BS2cuRIHHe2JRxwPo+0n5VD5CXVgg+lCYxTnCxI8CdyFaTumbs4IfAKwVI
wSN/btbwDUhW9hAHWHIRo+BpdJ4qeGcTDPKtsA==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mf5hcf6JE6yLm0jNCQnHMVmogjLlPz6re0FwG67yvOJ3FuEorru0emIeAKEwgOoxjUYNWvcM7QAH
/UEeB2EIdjLl6glPAUda0HjtaCU2rdncVdM8k6DSMBggc4yo18Qx5F+1TD/RoBgoo0jNkMdDy6wJ
JHjqlN+R01z3yYIMQ9f2z6ZaYncbBYEp4+YAb7g1D7CSMxP5cFRpQznRpYp0JwqJfT9CHzlKgdab
8B288NxeLM66iYodiTS+GSRGLGtDWXpz9yeiuiPe6kJxae2GJyHIMSfluO/0Slc3m24DQNdbojf8
jdc0G2UnrDe5mCUTfYiDmpOWTUJOdYo0FK0N2g==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 66016)
`pragma protect data_block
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
x+Z+B8ZJnFFRHg==
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
