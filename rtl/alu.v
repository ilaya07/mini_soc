module alu (
    input [1:0] a,
    input [1:0] b,
    input sel,
    output reg [1:0] alu_out
);

always @(*)
begin
    case (sel)

        1'b0: alu_out = a + b;

        1'b1: alu_out = a & b;

        default: alu_out = 2'b00;

    endcase
end

endmodule
