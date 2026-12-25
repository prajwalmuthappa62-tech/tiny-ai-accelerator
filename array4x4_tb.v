module array4x4_tb;
    reg clk = 0, rst = 1;
    reg signed [7:0] a_in [0:3];
    reg signed [7:0] b_in [0:3];
    wire signed [31:0] c [0:3][0:3];

    reg signed [7:0] A [0:3][0:3];
    reg signed [7:0] B [0:3][0:3];
    integer i, j, k, t, errors;
    integer expected;

    array4x4 dut (.clk(clk), .rst(rst),
                  .a_in(a_in), .b_in(b_in), .c(c));
    always #5 clk = ~clk;
    initial begin
        $dumpfile("array4x4.vcd");
        $dumpvars(0, array4x4_tb);
        errors = 0;

        for (i = 0; i < 4; i = i + 1)
            for (j = 0; j < 4; j = j + 1) begin
                A[i][j] = i * 4 + j + 1;
                B[i][j] = (i == j) ? 2 : 1;
            end

        for (i = 0; i < 4; i = i + 1) begin
            a_in[i] = 0; b_in[i] = 0;
        end

        @(negedge clk) rst = 0;

        for (t = 0; t < 11; t = t + 1) begin
            for (i = 0; i < 4; i = i + 1) begin
                k = t - i;
                a_in[i] = (k >= 0 && k < 4) ? A[i][k] : 0;
                b_in[i] = (k >= 0 && k < 4) ? B[k][i] : 0;
            end
            @(negedge clk);
        end

        for (i = 0; i < 4; i = i + 1)
            for (j = 0; j < 4; j = j + 1) begin
                expected = 0;
                for (k = 0; k < 4; k = k + 1)
                    expected = expected + A[i][k] * B[k][j];
                if (c[i][j] !== expected) begin
                    errors = errors + 1;
                    $display("MISMATCH at %0d,%0d: got %0d expected %0d",
                             i, j, c[i][j], expected);
                end
            end

        if (errors == 0) $display("PASS: all 16 results correct");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
