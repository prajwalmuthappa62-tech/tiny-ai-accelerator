module pe_tb;
    reg clk = 0, rst = 1;
    reg signed [7:0] a_in = 0, b_in = 0;
    wire signed [7:0] a_out, b_out;
    wire signed [31:0] acc;

    pe dut (.clk(clk), .rst(rst), .a_in(a_in), .b_in(b_in),
            .a_out(a_out), .b_out(b_out), .acc(acc));
    always #5 clk = ~clk;

    task step(input signed [7:0] x, y);
        begin
            a_in = x; b_in = y;
            @(negedge clk);
            $display("in: %0d %0d  out: %0d %0d  acc=%0d",
                     x, y, a_out, b_out, acc);
        end
    endtask

    initial begin
        $dumpfile("pe.vcd");
        $dumpvars(0, pe_tb);
        @(negedge clk) rst = 0;
        step(3, 4);
        step(-5, 6);
        step(7, 8);
        step(0, 0);
        $finish;
    end
endmodule
