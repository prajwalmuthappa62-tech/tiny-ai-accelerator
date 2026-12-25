module mac (
    input clk, rst,
    input signed [7:0] a, b,
    output reg signed [31:0] acc
);
    always @(posedge clk)
        if (rst) acc <= 0;
        else     acc <= acc + a * b;
endmodule
