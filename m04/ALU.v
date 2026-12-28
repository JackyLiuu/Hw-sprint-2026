module top_module(
    input [7:0]a,
    input [7:0]b,
    input [2:0]opcode,
    output reg [7:0]result,
    output reg carry,
    output zero);

always @(*) begin 
    result = 8'b0;
    carry = 1'b0;
    case(opcode) 
    3'b000: {carry, result} = a + b;        // ADD, 9th bit = carry
    3'b001: result = a - b;                 // SUB
    3'b010: result = a & b;                 // AND
    3'b011: result = a | b;                 // OR
    3'b100: result = a ^ b;                 // XOR
    3'b101: result = ~a;                    // NOT
    3'b110: result = a << 1;                // SHL
    3'b111: result = a >> 1;                // SHR
    default: result = 8'b0; 
    endcase
end

assign zero = (result == 8'b0);

endmodule 