connect
targets -set -filter {name =~ "ARM Cortex-A53 #0"}
rst -system
# Load bitstream
fpga -file ../hardware/export/dma_pio_zcu102.bit
# Download ELF
dow ../software/src/dma_demo.elf
con
