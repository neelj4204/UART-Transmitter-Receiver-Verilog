
module uart_top #(
    parameter CLKS_PER_BIT = 5208
)(
    input clk,
    input rst,
    input tx_start,
    input [7:0] tx_data,

    output tx,
    output tx_busy,
    output tx_done,

    output [7:0] rx_data,
    output rx_busy,
    output rx_done
);

wire rx;

assign rx = tx;

uart_tx #(
    .CLKS_PER_BIT(CLKS_PER_BIT)
) transmitter(
    clk,
    rst,
    tx_start,
    tx_data,
    tx,
    tx_busy,
    tx_done
);

uart_rx #(
    .CLKS_PER_BIT(CLKS_PER_BIT)
) receiver(
    clk,
    rst,
    rx,
    rx_data,
    rx_busy,
    rx_done
);

endmodule
