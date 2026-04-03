module dma_pio (
    input  wire clk,
    input  wire rst_n,
    input  wire [15:0] wbs_dat_i,
    output wire [15:0] wbs_dat_o,
    output wire irq
);
    // Minimal dummy PIO behavior
    assign wbs_dat_o = wbs_dat_i;
    assign irq = 1'b0;

endmodule