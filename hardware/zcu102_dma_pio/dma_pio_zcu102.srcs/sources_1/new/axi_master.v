module axi_master #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 32,
    parameter BURST_LEN  = 16
)(
    input  wire               clk,
    input  wire               rst_n,
    input  wire               start,
    input  wire [ADDR_WIDTH-1:0] addr,
    input  wire [DATA_WIDTH-1:0] data_in,
    output reg  [DATA_WIDTH-1:0] data_out,
    output reg                done,
    
    // AXI write channels
    output reg [ADDR_WIDTH-1:0] awaddr,
    output reg                  awvalid,
    input  wire                 awready,
    output reg [DATA_WIDTH-1:0] wdata,
    output reg                  wvalid,
    input  wire                 wready,
    input  wire                 bvalid,
    output reg                  bready,

    // AXI read channels
    output reg [ADDR_WIDTH-1:0] araddr,
    output reg                  arvalid,
    input  wire                 arready,
    input  wire [DATA_WIDTH-1:0] rdata,
    input  wire                 rvalid,
    output reg                  rready
);

    reg [1:0] state;
    reg [15:0] count;

    localparam IDLE  = 2'd0;
    localparam WRITE = 2'd1;
    localparam READ  = 2'd2;
    localparam DONE  = 2'd3;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state   <= IDLE;
            awvalid <= 1'b0;
            wvalid  <= 1'b0;
            arvalid <= 1'b0;
            bready  <= 1'b0;
            rready  <= 1'b0;
            done    <= 1'b0;
            count   <= 16'd0;
            data_out <= {DATA_WIDTH{1'b0}};
        end else begin
            // Default done pulse to 0; generate single-cycle pulse when DONE state reached
            done <= 1'b0;

            case(state)
                IDLE: begin
                    if(start) begin
                        awaddr  <= addr;
                        wdata   <= data_in;
                        awvalid <= 1'b1;
                        wvalid  <= 1'b1;
                        count   <= 16'd0;
                        state   <= WRITE;
                    end
                end

                WRITE: begin
                    if(awvalid && awready) awvalid <= 1'b0;

                    if(wvalid && wready) begin
                        count <= count + 1;
                        if(count == BURST_LEN-1) begin
                            wvalid <= 1'b0;
                            bready <= 1'b1;
                        end
                    end

                    if(bvalid && bready) begin
                        bready <= 1'b0;
                        state  <= READ;
                        araddr <= addr;
                        arvalid <= 1'b1;
                        rready  <= 1'b1;
                        count <= 16'd0;
                    end
                end

                READ: begin
                    if(arvalid && arready) arvalid <= 1'b0;

                    if(rvalid && rready) begin
                        data_out <= rdata;  // capture last read word
                        count <= count + 1;
                        if(count == BURST_LEN-1) begin
                            rready <= 1'b0;
                            state <= DONE;
                        end
                    end
                end

                DONE: begin
                    done  <= 1'b1; // single-cycle pulse for perf tracker
                    state <= IDLE;
                end
            endcase
        end
    end
endmodule