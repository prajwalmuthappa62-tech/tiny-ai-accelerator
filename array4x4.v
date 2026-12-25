module array4x4 (
    input clk, rst,
    input signed [7:0] a_in [0:3],
    input signed [7:0] b_in [0:3],
    output signed [31:0] c [0:3][0:3]
);
    wire signed [7:0] a_w [0:3][0:4];
    wire signed [7:0] b_w [0:4][0:3];

    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : row
            assign a_w[i][0] = a_in[i];
            assign b_w[0][i] = b_in[i];
        end
        for (i = 0; i < 4; i = i + 1) begin : r
            for (j = 0; j < 4; j = j + 1) begin : col
                pe u (.clk(clk), .rst(rst),
                      .a_in(a_w[i][j]),  .b_in(b_w[i][j]),
                      .a_out(a_w[i][j+1]), .b_out(b_w[i+1][j]),
                      .acc(c[i][j]));
            end
        end
    endgenerate
endmodule
