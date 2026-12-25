module array4x4_rand_tb;
    reg clk = 0, rst = 1;
    reg signed [7:0] a_in [0:3];
    reg signed [7:0] b_in [0:3];
    wire signed [31:0] c [0:3][0:3];

    reg signed [7:0] A [0:3][0:3];
    reg signed [7:0] B [0:3][0:3];
    integer ft, fe, r, n, i, j, k, t, errors, v;
    integer expected;

    array4x4 dut (.clk(clk), .rst(rst),
                  .a_in(a_in), .b_in(b_in), .c(c));
    always #5 clk = ~clk;
    initial begin
        ft = $fopen("tests.txt", "r");
        fe = $fopen("expected.txt", "r");
        errors = 0;

        for (n = 0; n < 1000; n = n + 1) begin
            for (i = 0; i < 4; i = i + 1)
                for (j = 0; j < 4; j = j + 1) begin
                    r = $fscanf(ft, "%d", v);
                    A[i][j] = v;
                end
            for (i = 0; i < 4; i = i + 1)
                for (j = 0; j < 4; j = j + 1) begin
                    r = $fscanf(ft, "%d", v);
                    B[i][j] = v;
                end

            rst = 1;
            for (i = 0; i < 4; i = i + 1) begin
                a_in[i] = 0; b_in[i] = 0;
            end
            @(negedge clk);
            @(negedge clk);
            rst = 0;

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
                    r = $fscanf(fe, "%d", expected);
                    if (c[i][j] !== expected) begin
                        errors = errors + 1;
                        if (errors < 5)
                            $display("MISMATCH test %0d at %0d,%0d: got %0d expected %0d",
                                     n, i, j, c[i][j], expected);
                    end
                end
        end

        if (errors == 0) $display("PASS: all 1000 tests correct");
        else $display("FAIL: %0d errors", errors);
        $finish;
    end
endmodule
