
module ram (
    input clk,
    input we,
    input [3:0] addr,
    input [7:0] data_in,
    output [7:0] data_out
);

    reg [7:0] mem [0:15];

    // Write operation
    always @(posedge clk) begin
        if (we)
            mem[addr] <= data_in;
    end

    // Read operation
    assign data_out = mem[addr];

endmodule
