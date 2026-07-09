`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.07.2026 12:23:28
// Design Name: 
// Module Name: fifo
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fifo #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
)(
    input  wire             clk,
    input  wire             rst_n,
    input  wire             write_en,
    input  wire             read_en,
    input  wire [WIDTH-1:0] data_in,

    output wire             full,
    output wire             empty,
    output reg  [WIDTH-1:0] data_out
);

    localparam ADDR_WIDTH  = $clog2(DEPTH);
    localparam COUNT_WIDTH = $clog2(DEPTH + 1);


    reg [WIDTH-1:0] memory [0:DEPTH-1];

    reg [ADDR_WIDTH-1:0]  wptr;
    reg [ADDR_WIDTH-1:0]  rptr;

    reg [COUNT_WIDTH-1:0] occupancy_counter;

    assign full  = (occupancy_counter == DEPTH);
    assign empty = (occupancy_counter == 0);


    always @(posedge clk)
    begin
        if (!rst_n)
        begin
            wptr              <= 0;
            rptr              <= 0;
            occupancy_counter <= 0;
            data_out          <= 0;
        end

        else
        begin
            case ({write_en, read_en})

                2'b00:
                begin
                    // No operation
                end

                2'b01:
                begin
                    if (occupancy_counter != 0)
                    begin
                        data_out <= memory[rptr];

                        occupancy_counter <= occupancy_counter - 1;

                        if (rptr == DEPTH-1)
                            rptr <= 0;
                        else
                            rptr <= rptr + 1;
                    end
                    else
                    begin
                        // FIFO Empty : Ignore read request
                    end
                end

                2'b10:
                begin
                    if (occupancy_counter != DEPTH)
                    begin
                        memory[wptr] <= data_in;

                        occupancy_counter <= occupancy_counter + 1;

                        if (wptr == DEPTH-1)
                            wptr <= 0;
                        else
                            wptr <= wptr + 1;
                    end
                    else
                    begin
                        // FIFO Full : Ignore write request
                    end
                end
                2'b11:
                begin
                    // FIFO Empty
                    if (occupancy_counter == 0)
                    begin
                        // Ignore read and perform write only

                        memory[wptr] <= data_in;

                        occupancy_counter <= occupancy_counter + 1;

                        if (wptr == DEPTH-1)
                            wptr <= 0;
                        else
                            wptr <= wptr + 1;
                    end

                    // FIFO contains valid data
                    else
                    begin
                        data_out <= memory[rptr];

                        if (rptr == DEPTH-1)
                            rptr <= 0;
                        else
                            rptr <= rptr + 1;

                        memory[wptr] <= data_in;

                        if (wptr == DEPTH-1)
                            wptr <= 0;
                        else
                            wptr <= wptr + 1;

                    end
                end

                default:
                begin
                    // case writeen for value either x or high impedence(z)
                end

            endcase
        end
    end

endmodule