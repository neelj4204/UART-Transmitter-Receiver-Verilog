
module uart_tx#(
    parameter CLKS_PER_BIT = 5208
)(
    input clk,
    input rst,
    input tx_start,
    input [7:0] tx_data,
    output reg tx,
    output reg tx_busy,
    output reg tx_done
);

reg [1:0] state;
reg [2:0] bit_count;
reg [7:0] shift_reg;
reg [12:0] baud_count;

localparam IDLE  = 2'b00,
           START = 2'b01,
           DATA  = 2'b10,
           STOP  = 2'b11;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= IDLE;
        tx <= 1'b1;
        tx_busy <= 1'b0;
        tx_done <= 1'b0;
        baud_count <= 0;
        bit_count <= 0;
        shift_reg <= 0;
    end

    else begin
        tx_done <= 1'b0;

        case (state)

            IDLE: begin
                tx <= 1'b1;
                tx_busy <= 1'b0;

                if(tx_start) begin
                    shift_reg <= tx_data;
                    baud_count <= 0;
                    bit_count <= 0;
                    tx_busy <= 1'b1;
                    tx <= 1'b0;
                    state <= START;
                end
            end

            START: begin
                tx <= 1'b0;

                if(baud_count < CLKS_PER_BIT - 1) begin
                    baud_count <= baud_count + 1;
                end
                else begin
                    baud_count <= 0;
                    bit_count <= 0;
                    tx <= shift_reg[0];
                    state <= DATA;
                end
            end

            DATA: begin
                if(baud_count < CLKS_PER_BIT - 1)
                    baud_count <= baud_count + 1'b1;

                else begin
                    baud_count <= 0;

                    if(bit_count < 7) begin
                        bit_count <= bit_count + 1'b1;
                        shift_reg <= shift_reg >> 1;
                        tx <= shift_reg[1];
                    end
                    else begin
                        bit_count <= 0;
                        tx <= 1'b1;
                        state <= STOP;
                    end
                end
            end

            STOP: begin
                tx <= 1'b1;

                if(baud_count < CLKS_PER_BIT - 1)
                    baud_count <= baud_count + 1;
                else begin
                    baud_count <= 0;
                    tx_busy <= 1'b0;
                    tx_done <= 1'b1;
                    state <= IDLE;
                end
            end

            default: begin
                state <= IDLE;
                tx <= 1'b1;
                tx_busy <= 1'b0;
                tx_done <= 1'b0;
                baud_count <= 0;
                bit_count <= 0;
            end

        endcase
    end
end

endmodule
