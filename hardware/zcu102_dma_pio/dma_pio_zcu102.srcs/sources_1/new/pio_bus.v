module pio_bus (
    input  wire        clk,
    input  wire        rst_n,
    input  wire [15:0] cpu_data_in,
    output reg  [15:0] cpu_data_out,
    input  wire        cpu_wr,
    input  wire        cpu_rd,
    output reg         ready
);
    reg [15:0] regfile;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            regfile       <= 16'd0;
            cpu_data_out  <= 16'd0;
            ready         <= 1'b0;
        end else begin
            // Default ready low
            ready <= 1'b0;

            // Write operation
            if(cpu_wr) begin
                regfile <= cpu_data_in;
                ready <= 1'b1;   // single-cycle pulse
            end

            // Read operation
            if(cpu_rd) begin
                cpu_data_out <= regfile;
                ready <= 1'b1;   // single-cycle pulse
            end
        end
    end
endmodule