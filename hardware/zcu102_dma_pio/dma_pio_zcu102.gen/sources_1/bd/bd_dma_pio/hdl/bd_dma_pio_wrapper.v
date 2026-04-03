//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2025.1 (lin64) Build 6140274 Wed May 21 22:58:25 MDT 2025
//Date        : Fri Mar 20 13:51:31 2026
//Host        : stile.lps.umd.edu running 64-bit Ubuntu 24.04.3 LTS
//Command     : generate_target bd_dma_pio_wrapper.bd
//Design      : bd_dma_pio_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_dma_pio_wrapper
   (dip_switches_8bits_tri_i);
  input [7:0]dip_switches_8bits_tri_i;

  wire [7:0]dip_switches_8bits_tri_i;

  bd_dma_pio bd_dma_pio_i
       (.dip_switches_8bits_tri_i(dip_switches_8bits_tri_i));
endmodule
