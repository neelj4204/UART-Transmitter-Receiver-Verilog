module uart_rx #(
    parameter CLKS_PER_BIT = 5208
)( 
    input clk,
    input rst,
    input rx,
    output reg [7:0] rx_data,
    output reg rx_busy,
    output reg rx_done
);

localparam IDLE = 2'b00,
          START = 2'b01,
           DATA = 2'b10,
           STOP = 2'b11;
           
reg [1:0] state;
reg [2:0] bit_count;
reg [7:0] shift_reg;
reg [12:0] baud_count;

reg rx_sync_1;

reg rx_sync_2;

always @(posedge clk or posedge rst) begin
    if(rst) begin
        rx_sync_1 <= 1'b1;
        rx_sync_2 <= 1'b1;
    end
    else begin
        rx_sync_1 <= rx;
        rx_sync_2 <= rx_sync_1;
    end
end

always @(posedge clk or posedge rst) begin
    if(rst) begin
        state <= IDLE;
        rx_data <= 0;
        shift_reg <= 0;
        baud_count <= 0;
        bit_count <= 0;
        rx_busy <= 0;
        rx_done <= 0;
     end
     
     else begin
        rx_done <= 0;
        
        case(state)
            
            IDLE: begin
                rx_busy <= 0;
                
                if(rx_sync_2 == 1'b0) begin
                    baud_count <= 0;
                    bit_count <= 0;
                    rx_busy <= 1;
                    state <= START;
                end
            end
            
            START: begin
                        if(baud_count < (CLKS_PER_BIT/2) - 1) begin
                            baud_count <= baud_count + 1;
                        end
                        
                        else begin
                            baud_count <= 0;
                            
                            if(rx_sync_2 == 1'b0) begin
                                bit_count <= 0;
                                state <= DATA;
                            end
                            
                            else begin
                                state <= IDLE;
                                rx_busy <= 1'b0;
                            end
                        end
                    end
             DATA:  begin
                        if(baud_count < CLKS_PER_BIT - 1) begin
                            baud_count <= baud_count + 1;
                        end
                        
                        else begin
                            baud_count <= 0;
                            
                            shift_reg[bit_count] <= rx_sync_2;
                            
                            if(bit_count < 7) begin
                                bit_count <= bit_count + 1;
                            end
                            
                            else begin
                                bit_count <= 0;
                                state <= STOP;
                            end
                         end
                    end
             STOP: begin
                        if(baud_count < CLKS_PER_BIT - 1)
                            baud_count <= baud_count + 1;
                        
                        else begin
                            baud_count <= 0;
                            
                            if(rx_sync_2 == 1'b1) begin
                                rx_data <= shift_reg;
                                rx_done <= 1'b1;
                            end
                            
                            rx_busy <= 1'b0;
                            state <= IDLE;
                        end
                    end
            default: begin
                        state <= IDLE;
                        baud_count <= 0;
                        bit_count <= 0;
                        rx_busy <= 0;
                     end
          endcase
    end
end
endmodule
