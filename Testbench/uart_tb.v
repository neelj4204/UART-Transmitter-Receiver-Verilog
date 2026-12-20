`timescale 1ns/1ps

module uart_tb;

reg clk;
reg rst;
reg tx_start;
reg [7:0] tx_data;

wire tx;
wire tx_busy;
wire tx_done;

uart_tx #(.CLKS_PER_BIT(5208)) uut (clk, rst, tx_start, tx_data, tx, tx_busy, tx_done);

initial begin
    clk = 0;
    forever #10 clk= ~clk;
end

initial begin
    rst = 1;
    tx_start = 0;
    tx_data = 8'b01010011;
    
    #100;
    rst = 0;
    
    #100;
    tx_start = 1;
    
    #20;
    tx_start = 0;
    
    wait(tx_done == 1);
    
    $display("Transmission Completed");
    $finish;
end

endmodule