`timescale 1ns / 1ps

module uart_rx_tb;

reg clk;
reg rst;
reg rx;

wire [7:0] rx_data;
wire rx_busy;
wire rx_done;

parameter CLKS_PER_BIT = 5208;

uart_rx #(
    .CLKS_PER_BIT(CLKS_PER_BIT)
) uut (
    .clk(clk),
    .rst(rst),
    .rx(rx),
    .rx_data(rx_data),
    .rx_busy(rx_busy),
    .rx_done(rx_done)
);

always #10 clk = ~clk;

task send_bit;
    input bit_value;
    begin
        rx = bit_value;
        #(CLKS_PER_BIT * 20);
    end
endtask

initial
begin
    clk = 0;
    rst = 1;
    rx = 1;

    #100;
    rst = 0;

    #100;

    send_bit(0);

    send_bit(1);
    send_bit(1);
    send_bit(0);
    send_bit(0);
    send_bit(1);
    send_bit(0);
    send_bit(1);
    send_bit(0);

    send_bit(1);

    #1000;

    if (rx_data == 8'b01010011)
        $display("PASS: Received data = %b", rx_data);
    else
        $display("FAIL: Received data = %b", rx_data);

    $finish;
end

endmodule
