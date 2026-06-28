module tb_pipelined_multiplier;
    reg clk, rst;
    reg [7:0] A, B;
    reg valid_in;
    wire [15:0] P;
    wire valid_out;

pipelined_multiplier dut (
    .clk(clk),
    .rst(rst),
    .A(A),
    .B(B),
    .valid_in(valid_in),
    .P(P),
    .valid_out(valid_out)
);

always #5 clk = ~clk;
initial begin
    $dumpfile("mul.vcd");
    $dumpvars(0, tb_pipelined_multiplier);
    clk = 0;
    rst = 1;
    valid_in = 0;
    A = 0;
    B = 0;
    #10 rst = 0;

    #10 A = 8'd10; B = 8'd3; valid_in = 1;
    #10 valid_in = 0;

    #10 A = 8'd7; B = 8'd6; valid_in = 1;
    #10 valid_in = 0;

    #10 A = 8'd12; B = 8'd4; valid_in = 1;
    #10 valid_in = 0;

    #50 $finish;
  end
endmodule