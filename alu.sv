module alu #(
    parameter int WIDTH = 8
) (
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    input  logic [2:0]       op,
    output logic [WIDTH-1:0] y,
    output logic             carry,
    output logic             zero
);
    logic [WIDTH:0] arithmetic_result;

    always_comb begin
        y = '0;
        carry = 1'b0;
        arithmetic_result = '0;

        case (op)
            3'b000: begin // ADD
                arithmetic_result = {1'b0, a} + {1'b0, b};
                y = arithmetic_result[WIDTH-1:0];
                carry = arithmetic_result[WIDTH];
            end
            3'b001: begin // SUB: carry means no borrow
                arithmetic_result = {1'b0, a} + {1'b0, ~b} + 1'b1;
                y = arithmetic_result[WIDTH-1:0];
                carry = arithmetic_result[WIDTH];
            end
            3'b010: y = a & b;
            3'b011: y = a | b;
            3'b100: y = a ^ b;
            3'b101: y = {{(WIDTH-1){1'b0}}, (a < b)}; // unsigned SLT
            default: y = '0;
        endcase

        zero = (y == '0);
    end
endmodule
