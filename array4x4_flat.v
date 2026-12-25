module array4x4_flat (
    input clk, rst,
    input [31:0] a_flat,
    input [31:0] b_flat,
    output [511:0] c_flat
);
    wire signed [7:0] a_w [0:3][0:4];
    wire signed [7:0] b_w [0:4][0:3];
    wire signed [31:0] c_w [0:3][0:3];

    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : edge_in
            assign a_w[i][0] = a_flat[8*i +: 8];
            assign b_w[0][i] = b_flat[8*i +: 8];
        end
        for (i = 0; i < 4; i = i + 1) begin : r
            for (j = 0; j < 4; j = j + 1) begin : col
                pe u (.clk(clk), .rst(rst),
                      .a_in(a_w[i][j]), .b_in(b_w[i][j]),
                      .a_out(a_w[i][j+1]), .b_out(b_w[i+1][j]),
                      .acc(c_w[i][j]));
                assign c_flat[32*(4*i+j) +: 32] = c_w[i][j];
            end
        end
    endgenerate
endmodule
