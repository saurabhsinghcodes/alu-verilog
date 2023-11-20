module alu_sv (
    input  logic [3:0] a, b,
    input  logic [2:0] opcode,
    output logic [3:0] result,
    output logic carry, zero
);
    typedef enum logic [2:0] {
        ADD=0, SUB=1, AND_OP=2, OR_OP=3, XOR_OP=4, NOT_OP=5, SLL=6, SRL=7
    } op_t;

    always_comb begin
        carry = 1'b0;
        unique case (op_t'(opcode))
            ADD:    {carry, result} = a + b;
            SUB:    {carry, result} = a - b;
            AND_OP: result = a & b;
            OR_OP:  result = a | b;
            XOR_OP: result = a ^ b;
            NOT_OP: result = ~a;
            SLL:    result = a << 1;
            SRL:    result = a >> 1;
        endcase
    end
    assign zero = (result == '0);
endmodule
