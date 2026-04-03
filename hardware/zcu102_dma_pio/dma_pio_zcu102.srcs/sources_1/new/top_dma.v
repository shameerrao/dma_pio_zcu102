module top_dma (
    input  wire clk,
    input  wire rst_n,
    input  wire sw0,
    output wire led0,
    input  wire [15:0] wbs_dat_i,
    output wire [15:0] wbs_dat_o,
    output wire irq
);

    // DMA PIO instantiation
    dma_pio u_dma (
        .clk(clk),
        .rst_n(rst_n),
        .wbs_dat_i(wbs_dat_i),
        .wbs_dat_o(wbs_dat_o),
        .irq(irq)
    );

    // Simple LED logic
    assign led0 = sw0;

endmodule