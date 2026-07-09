`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.07.2026 12:23:48
// Design Name: 
// Module Name: fifo_tb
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

`timescale 1ns/1ps

module fifo_tb;

    parameter DEPTH      = 16;
    parameter WIDTH     = 8;

    reg clk;
    reg rst_n;
    reg write_en;
    reg read_en;
    reg [WIDTH-1:0] data_in;
    reg [7:0] test_data [0:3];

    wire full;
    wire empty;
    wire [WIDTH-1:0] data_out;
    integer i;
    
    fifo #(
        .DEPTH(DEPTH),
        .WIDTH(WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .write_en(write_en),
        .read_en(read_en),
        .data_in(data_in),
        .full(full),
        .empty(empty),
        .data_out(data_out)
    );
    //--------------------------------------------------
    // Clock Generation
    //--------------------------------------------------
    always #5 clk = ~clk;
    initial
        begin
        test_data[0] = 8'h11;
        test_data[1] = 8'h22;
        test_data[2] = 8'h33;
        test_data[3] = 8'h44;
        end
    initial
    begin
        clk      = 0;
        rst_n    = 0;
        write_en = 0;
        read_en  = 0;
        data_in  = 0;
        repeat (5)
        @(posedge clk);
            rst_n = 1;
            $display("\n----- Reset Completed -----");
            
//--------------------------------------------------
// Test 1 : Single Write
//--------------------------------------------------          
       $display("\n----- Test 1 : Single Write -----");
            @(posedge clk);
            data_in = 8'h55;
            write_en = 1;
            @(posedge clk);
            write_en = 0;
            data_in = 0;
            
//--------------------------------------------------
// Test 2 : Single Read
//--------------------------------------------------
       $display("\n----- Test 2 : Single Read -----");
            @(posedge clk);
            read_en = 1;
            @(posedge clk);
            read_en = 0;
            @(posedge clk);

//--------------------------------------------------
// Test 3 : FILL FIFO
//--------------------------------------------------
        $display("\n----- Test 3 : Fill FIFO -----");

        for (i = 0; i < DEPTH; i = i + 1)
        begin
            data_in  = $random;
            write_en = 1;
            @(posedge clk);
            write_en = 0;
            data_in = 0;
            @(posedge clk);
        end
        
//--------------------------------------------------
// Test 4 : Overflow
//--------------------------------------------------

        $display("\n----- Test 4 : Overflow -----");

            data_in  = 8'hAA;
            write_en = 1;
            @(posedge clk);
            write_en = 0;
            data_in  = 0;
            @(posedge clk);
            
//--------------------------------------------------
// Test 5 : Empty FIFO
//--------------------------------------------------

        $display("\n----- Test 5 : Empty FIFO -----");

        for(i = 0; i < DEPTH; i = i + 1)
            begin
            read_en = 1;
            @(posedge clk);
            read_en = 0;
            @(posedge clk);
            end
            
//--------------------------------------------------
// Test 6 : Underflow
//--------------------------------------------------

        $display("\n----- Test 6 : Underflow -----");

        read_en = 1;
        @(posedge clk);
        read_en = 0;
        @(posedge clk);
      
//--------------------------------------------------
// Test 7 : Simultaneous Read & Write
//--------------------------------------------------

        $display("\n----- Test 7 : Simultaneous Read & Write -----");

// Preload FIFO
        for(i = 0; i < 4; i = i + 1)
        begin
            data_in  = test_data[i];
            write_en = 1;
            @(posedge clk);
            write_en = 0;
            @(posedge clk);
        end

// Simultaneous transaction

        data_in  = 8'hAA;
        write_en = 1;
        read_en  = 1;
        @(posedge clk);
        write_en = 0;
        read_en  = 0;
        @(posedge clk);
          
//--------------------------------------------------
// Test 8 : Pointer Wrap-around
//--------------------------------------------------

        $display("\n----- Test 8 : Pointer Wrap-around -----");

//--------------------------------------------------
// Step 1 : Write 8 values
//--------------------------------------------------

        for(i = 0; i < 8; i = i + 1)
        begin
            data_in  = i + 8'h10;      // 10,11,12...17
            write_en = 1;

            @(posedge clk);

            write_en = 0;
            data_in  = 0;

            @(posedge clk);
        end

//--------------------------------------------------
// Step 2 : Read 5 values
//--------------------------------------------------

        for(i = 0; i < 5; i = i + 1)
        begin
            read_en = 1;

            @(posedge clk);

            read_en = 0;

            @(posedge clk);
        end

//--------------------------------------------------
// Step 3 : Write 5 more values
//--------------------------------------------------

        for(i = 0; i < 5; i = i + 1)
        begin
            data_in  = i + 8'hA0;      // A0,A1,A2,A3,A4
            write_en = 1;

            @(posedge clk);

            write_en = 0;
            data_in  = 0;

            @(posedge clk);
        end

        @(posedge clk);

//--------------------------------------------------
// End Simulation
//--------------------------------------------------

$display("\nSimulation Completed Successfully");
$finish;
    end
    
  //--------------------------------------------------
  // Monitor
  //--------------------------------------------------  
    initial
begin
    $monitor(
        "Time=%0t | WR=%b RD=%b | DIN=%h DOUT=%h | WPTR=%0d RPTR=%0d | COUNT=%0d | FULL=%b EMPTY=%b",
        $time, write_en, read_en, data_in, data_out, dut.wptr, dut.rptr, dut.occupancy_counter, full, empty
    );
end
endmodule