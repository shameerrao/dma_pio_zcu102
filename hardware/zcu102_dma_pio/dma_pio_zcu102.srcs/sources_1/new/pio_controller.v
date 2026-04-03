module pio_controller (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        enable,
    input  wire [15:0] data_in,
    output reg  [15:0] data_out,
    output reg         done
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_out <= 16'd0;
            done     <= 1'b0;
        end else if (enable) begin
            data_out <= data_in; // simple PIO copy
            done     <= 1'b1;    // instant for small transfer
        end else begin
            done <= 1'b0;
        end
    end

endmodule