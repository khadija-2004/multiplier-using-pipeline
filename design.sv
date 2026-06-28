module pipelined_multiplier (
    input clk,
    input rst,
    input [7:0] A,
    input [7:0] B,
    input valid_in,
    output reg [15:0] P,
    output reg valid_out
);
    reg [7:0] A_reg, B_reg;
    reg valid_reg;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            A_reg <= 0;
            B_reg <= 0;
            valid_reg <= 0;
        end else begin
            A_reg <= A;
            B_reg <= B;
            valid_reg <= valid_in;
        end
    end
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            P <= 0;
            valid_out <= 0;
        end else begin
            P <= A_reg * B_reg;
            valid_out <= valid_reg;
        end
    end
endmodule