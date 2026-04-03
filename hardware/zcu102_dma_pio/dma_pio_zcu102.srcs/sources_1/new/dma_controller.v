module dma_controller (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        enable,
    input  wire [15:0] data_in,
    output reg  [15:0] data_out,
    output reg         done
);

    reg [7:0] count;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count    <= 8'd0;
            data_out <= 16'd0;
            done     <= 1'b0;
        end else if (enable) begin
            data_out <= data_in + count; // dummy transfer logic
            count    <= count + 1;
            done     <= (count == 8'd255); // example: 256-word transfer
        end else begin
            count <= 8'd0;
            done  <= 1'b0;
        end
    end

endmodule