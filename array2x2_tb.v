module array2x2_tb;
    reg clk = 0, rst = 1;
    reg signed [7:0] a0 = 0, a1 = 0, b0 = 0, b1 = 0;
    wire signed [31:0] c00, c01, c10, c11;

    array2x2 dut (.clk(clk), .rst(rst), .a0(a0), .a1(a1),
                  .b0(b0), .b1(b1),
                  .c00(c00), .c01(c01), .c10(c10), .c11(c11));
    always #5 clk = ~clk;

    initial begin
        $dumpfile("array2x2.vcd");
        $dumpvars(0, array2x2_tb);
        @(negedge clk) rst = 0;

        a0 = 1; a1 = 0; b0 = 5; b1 = 0;
        @(negedge clk);
        a0 = 2; a1 = 3; b0 = 7; b1 = 6;
        @(negedge clk);
        a0 = 0; a1 = 4; b0 = 0; b1 = 8;
        @(negedge clk);
        a0 = 0; a1 = 0; b0 = 0; b1 = 0;
        @(negedge clk);
        @(negedge clk);

        $display("c00=%0d c01=%0d", c00, c01);
        $display("c10=%0d c11=%0d", c10, c11);
        $finish;
    end
endmodule
