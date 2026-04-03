module transfer_select #(
    parameter DMA_THRESHOLD = 32
)(
    input  wire [15:0] transfer_size,
    output wire        use_dma
);

    // Select DMA if transfer_size >= DMA_THRESHOLD, otherwise PIO
    assign use_dma = (transfer_size >= DMA_THRESHOLD);

endmodule