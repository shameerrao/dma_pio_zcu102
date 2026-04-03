module perf_tracker (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,
    input  wire        done,
    input  wire        use_dma,                // New: 1 = DMA, 0 = PIO
    input  wire [15:0] words_transferred,
    
    // Outputs
    output reg  [31:0] cycle_count,
    output reg  [31:0] total_words,
    output reg  [31:0] last_latency,
    output reg  [31:0] last_throughput,     
    output reg  [31:0] avg_throughput,
    
    // DMA vs PIO metrics
    output reg  [31:0] dma_total_words,
    output reg  [31:0] dma_total_cycles,
    output reg  [31:0] dma_last_latency,
    output reg  [31:0] dma_last_throughput,
    
    output reg  [31:0] pio_total_words,
    output reg  [31:0] pio_total_cycles,
    output reg  [31:0] pio_last_latency,
    output reg  [31:0] pio_last_throughput
);

    reg running;
    reg [31:0] total_cycles;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cycle_count          <= 32'd0;
            total_words          <= 32'd0;
            last_latency         <= 32'd0;
            last_throughput      <= 32'd0;
            avg_throughput       <= 32'd0;
            total_cycles         <= 32'd0;
            running              <= 1'b0;
            
            dma_total_words      <= 32'd0;
            dma_total_cycles     <= 32'd0;
            dma_last_latency     <= 32'd0;
            dma_last_throughput  <= 32'd0;
            
            pio_total_words      <= 32'd0;
            pio_total_cycles     <= 32'd0;
            pio_last_latency     <= 32'd0;
            pio_last_throughput  <= 32'd0;
        end else begin
            if (start && !running) begin
                running      <= 1'b1;
                cycle_count  <= 32'd0;
            end else if (running) begin
                cycle_count  <= cycle_count + 1;
                total_cycles <= total_cycles + 1;

                if (done) begin
                    last_latency     <= cycle_count;
                    total_words      <= total_words + words_transferred;
                    last_throughput  <= (cycle_count == 0) ? 32'd0 : (words_transferred / cycle_count);
                    avg_throughput   <= (total_cycles == 0) ? 32'd0 : (total_words / total_cycles);
                    running          <= 1'b0;

                    // Track DMA vs PIO separately
                    if (use_dma) begin
                        dma_last_latency     <= cycle_count;
                        dma_last_throughput  <= (cycle_count == 0) ? 32'd0 : (words_transferred / cycle_count);
                        dma_total_words      <= dma_total_words + words_transferred;
                        dma_total_cycles     <= dma_total_cycles + cycle_count;
                    end else begin
                        pio_last_latency     <= cycle_count;
                        pio_last_throughput  <= (cycle_count == 0) ? 32'd0 : (words_transferred / cycle_count);
                        pio_total_words      <= pio_total_words + words_transferred;
                        pio_total_cycles     <= pio_total_cycles + cycle_count;
                    end
                end
            end
        end
    end
endmodule