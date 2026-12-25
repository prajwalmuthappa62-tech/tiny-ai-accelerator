module array2x2 (
    input clk, rst,
    input signed [7:0] a0, a1,
    input signed [7:0] b0, b1,
    output signed [31:0] c00, c01, c10, c11
);
    wire signed [7:0] a00_r, a01_r, a10_r, a11_r;
    wire signed [7:0] b00_d, b01_d, b10_d, b11_d;

    pe p00 (.clk(clk), .rst(rst), .a_in(a0),    .b_in(b0),
            .a_out(a00_r), .b_out(b00_d), .acc(c00));
    pe p01 (.clk(clk), .rst(rst), .a_in(a00_r), .b_in(b1),
            .a_out(a01_r), .b_out(b01_d), .acc(c01));
    pe p10 (.clk(clk), .rst(rst), .a_in(a1),    .b_in(b00_d),
            .a_out(a10_r), .b_out(b10_d), .acc(c10));
    pe p11 (.clk(clk), .rst(rst), .a_in(a10_r), .b_in(b01_d),
            .a_out(a11_r), .b_out(b11_d), .acc(c11));
endmodule

