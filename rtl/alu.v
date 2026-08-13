module alu #(parameter WIDTH = 8)

(
    input  [WIDTH-1:0] A,
    input  [WIDTH-1:0] B,
    input  [2:0] opcode,

    output reg [WIDTH-1:0] result,
    output reg carry,
    output reg zero,
    output reg overflow,
    output reg negative
);

always @(*) begin

    result = 0;
    carry = 0;
    overflow = 0;

    case(opcode)

        3'b000: begin
            {carry, result} = A + B;
            overflow = (A[WIDTH-1] == B[WIDTH-1]) &&
                       (result[WIDTH-1] != A[WIDTH-1]);
        end

        3'b001: begin
            {carry, result} = A - B;
            overflow = (A[WIDTH-1] != B[WIDTH-1]) &&
                       (result[WIDTH-1] != A[WIDTH-1]);
        end

        3'b010: begin
            result = A & B;
        end

        3'b011: begin
            result = A | B;
        end

        3'b100: begin
            result = A ^ B;
        end

        3'b101: begin
            result = ~A;
        end

        3'b110: begin
            result = A << 1;
            carry = A[WIDTH-1];
        end

        3'b111: begin
            result = A >> 1;
            carry = A[0];
        end

        default: begin
            result = 0;
        end

    endcase

    zero = (result == 0);
    negative = result[WIDTH-1];

end

endmodule