module mac_tb;
    reg clk = 0, rst = 1;
    reg signed [7:0] a = 0, b = 0;
    wire signed [31:0] acc;

    mac dut (.clk(clk), .rst(rst), .a(a), .b(b), .acc(acc));
    always #5 clk = ~clk;

    task step(input signed [7:0] x, y);
        begin
            a = x; b = y;
            @(negedge clk);
            $display("a=%0d b=%0d acc=%0d", a, b, acc);
        end
    endtask

    initial begin
        $dumpfile("mac.vcd");
        $dumpvars(0, mac_tb);
        @(negedge clk) rst = 0;
        step(3, 4);
        step(-5, 6);
        step(127, 127);
        step(-128, 127);
        $finish;
    end
endmodule
