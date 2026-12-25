module pe (
    input clk, rst,
    input signed [7:0] a_in, b_in,
    output reg signed [7:0] a_out, b_out,
    output reg signed [31:0] acc
);
    always @(posedge clk) begin
        if (rst) begin
            a_out <= 0;
            b_out <= 0;
            acc   <= 0;
        end else begin
            a_out <= a_in;
            b_out <= b_in;
            acc   <= acc + a_in * b_in;
        end
    end
endmodule

