
`timescale 1ns / 1ps

module uart_top_tb;

reg clk;
reg rst;
reg tx_start;
reg [7:0] tx_data;

wire tx;
wire tx_busy;
wire tx_done;

wire [7:0] rx_data;
wire rx_busy;
wire rx_done;

parameter CLKS_PER_BIT = 5208;

uart_top #(
    .CLKS_PER_BIT(CLKS_PER_BIT)
) uut (
    .clk(clk),
    .rst(rst),
    .tx_start(tx_start),
    .tx_data(tx_data),
    .tx(tx),
    .tx_busy(tx_busy),
    .tx_done(tx_done),
    .rx_data(rx_data),
    .rx_busy(rx_busy),
    .rx_done(rx_done)
);

always #10 clk = ~clk;

task transmit_byte;
    input [7:0] data;
    begin
        @(negedge clk);
        tx_data = data;
        tx_start = 1;

        @(negedge clk);
        tx_start = 0;
        
        $display("[%0t] Starting transmission: %h", $time, data);
        
        wait(rx_done == 1'b1);
        $display("[%0t] Receiver completed: %h", $time, data);
        
        #1;

        if (rx_data == data)
            $display("PASS: Sent=%h Received=%h", data, rx_data);
        else
            $display("FAIL: Sent=%h Received=%h", data, rx_data);

        wait(tx_done == 1'b1);
        @(negedge clk);
    end
endtask

initial
begin
    clk = 0;
    rst = 1;
    tx_start = 0;
    tx_data = 0;

    #100;
    rst = 0;

    transmit_byte(8'h53);
    transmit_byte(8'hA5);
    transmit_byte(8'h3C);
    transmit_byte(8'h00);
    transmit_byte(8'hFF);
    transmit_byte(8'h55);
    transmit_byte(8'hAA);

    #100;
    $finish;
end

initial
begin
    #12000000;
    $display("TIMEOUT!");
    $finish;
end

endmodule
