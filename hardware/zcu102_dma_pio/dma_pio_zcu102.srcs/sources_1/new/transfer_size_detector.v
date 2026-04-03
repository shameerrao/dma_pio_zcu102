module transfer_size_detector (
    input  wire [15:0] sw,
    output reg  [15:0] transfer_size
);

    always @(*) begin
        case (sw)
            16'h0001: transfer_size = 16'd1;
            16'h0002: transfer_size = 16'd2;
            16'h0004: transfer_size = 16'd4;
            16'h0008: transfer_size = 16'd8;
            16'h0010: transfer_size = 16'd16;
            16'h0020: transfer_size = 16'd32;
            16'h0040: transfer_size = 16'd64;
            16'h0080: transfer_size = 16'd128;
            16'h0100: transfer_size = 16'd256;
            16'h0200: transfer_size = 16'd512;
            16'h0400: transfer_size = 16'd1024;
            16'h0800: transfer_size = 16'd2048;
            16'h1000: transfer_size = 16'd4096;
            16'h2000: transfer_size = 16'd8192;
            16'h4000: transfer_size = 16'd16384;
            16'h8000: transfer_size = 16'd32768;
            default:  transfer_size = 16'd0; // No switches => no transfer
        endcase
    end

endmodule