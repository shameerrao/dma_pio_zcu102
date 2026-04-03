module top (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] sw,
    output wire [15:0] led,
    // AXI4-Lite master interface
    output wire [31:0] m_axi_awaddr,
    output wire        m_axi_awvalid,
    input  wire        m_axi_awready,
    output wire [31:0] m_axi_wdata,
    output wire        m_axi_wvalid,
    input  wire        m_axi_wready,
    input  wire        m_axi_bvalid,
    output wire        m_axi_bready,
    output wire [31:0] m_axi_araddr,
    output wire        m_axi_arvalid,
    input  wire        m_axi_arready,
    input  wire [31:0] m_axi_rdata,
    input  wire        m_axi_rvalid,
    output wire        m_axi_rready
);

    wire use_dma;
    wire start_transfer;
    wire dma_done;
    wire pio_done;
    wire done_transfer;
    wire [15:0] transfer_size;

    // Start transfer when any switch is toggled
    assign start_transfer = |sw;

    // Transfer size detector
    transfer_size_detector tsd (
        .sw(sw),
        .transfer_size(transfer_size)
    );

    // Decide DMA or PIO
    transfer_select ts (
        .transfer_size(transfer_size),
        .use_dma(use_dma)
    );

    // DMA and PIO data wires
    wire [31:0] dma_data_out;
    wire [15:0] pio_data_out;

    // AXI master instance
    axi_master dma_inst (
        .clk(clk),
        .rst_n(rst_n),
        .start(start_transfer & use_dma),
        .addr(32'h40000000),
        .data_in({16'd0, transfer_size}),
        .data_out(dma_data_out),
        .done(dma_done),
        // AXI channels
        .awaddr(m_axi_awaddr),
        .awvalid(m_axi_awvalid),
        .awready(m_axi_awready),
        .wdata(m_axi_wdata),
        .wvalid(m_axi_wvalid),
        .wready(m_axi_wready),
        .bvalid(m_axi_bvalid),
        .bready(m_axi_bready),
        .araddr(m_axi_araddr),
        .arvalid(m_axi_arvalid),
        .arready(m_axi_arready),
        .rdata(m_axi_rdata),
        .rvalid(m_axi_rvalid),
        .rready(m_axi_rready)
    );

    // PIO bus instance
    pio_bus pio_inst (
        .clk(clk),
        .rst_n(rst_n),
        .cpu_data_in(transfer_size),
        .cpu_data_out(pio_data_out),
        .cpu_wr(start_transfer & ~use_dma),
        .cpu_rd(1'b0),
        .ready(pio_done)
    );

    // Select which done signal is active
    assign done_transfer = use_dma ? dma_done : pio_done;

    // Performance tracker
    perf_tracker perf_inst (
        .clk(clk),
        .rst_n(rst_n),
        .start(start_transfer),
        .done(done_transfer),
        .use_dma(use_dma),               // DMA/PIO tracking
        .words_transferred(transfer_size),
        
        // General outputs
        .cycle_count(),                  // Optional: can be monitored in simulation
        .total_words(),
        .last_latency(),
        .last_throughput(),
        .avg_throughput(),
        
        // DMA metrics
        .dma_total_words(),
        .dma_total_cycles(),
        .dma_last_latency(),
        .dma_last_throughput(),
        
        // PIO metrics
        .pio_total_words(),
        .pio_total_cycles(),
        .pio_last_latency(),
        .pio_last_throughput()
    );

    // LEDs for status
    assign led[0]   = use_dma;         // DMA active
    assign led[1]   = done_transfer;   // Transfer done
    assign led[15:2] = 14'd0;

endmodule