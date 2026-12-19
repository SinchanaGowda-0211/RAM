
`timescale 1ns/1ps

module ram_tb;

    reg clk;
    reg we;
    reg [3:0] addr;
    reg [7:0] data_in;
    wire [7:0] data_out;

    // DUT instantiation
    ram uut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        we = 0;
        addr = 0;
        data_in = 0;

        // Write data into RAM
        #10;
        we = 1;
        addr = 4'd0;
        data_in = 8'hA5;

        #10;
        addr = 4'd1;
        data_in = 8'h3C;

        #10;
        addr = 4'd2;
        data_in = 8'hF0;

        // Stop writing
        #10;
        we = 0;

        // Read data from RAM
        addr = 4'd0;
        #10;
        $display("Address = %d, Data = %h", addr, data_out);

        addr = 4'd1;
        #10;
        $display("Address = %d, Data = %h", addr, data_out);

        addr = 4'd2;
        #10;
        $display("Address = %d, Data = %h", addr, data_out);

        #10;
        $finish;

    end

endmodule
