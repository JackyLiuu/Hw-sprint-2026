module top_module(
    input clk,
    input reset,
    input [7:0]a,
    input [7:0]b,
    input [2:0]opcode,
    output reg [7:0]result,
    output reg carry,
    output reg overflow,
    output zero);

wire [8:0] sum = a + b;

always @(posedge clk) begin 
    if(reset) begin 
    result <= 8'b0;
    carry <= 1'b0; 
    overflow <= 1'b0;
    end

    else begin 
    carry <= 1'b0; 
    overflow <= 1'b0;
    case(opcode) 
    3'b000: begin {carry, result} <= sum;   
                overflow <= (a[7] == b[7]) && (sum[7] != a[7]);
             end // ADD, 9th bit = carry
    3'b001: result <= a - b;                 // SUB
    3'b010: result <= a & b;                 // AND
    3'b011: result <= a | b;                 // OR
    3'b100: result <= a ^ b;                 // XOR
    3'b101: result <= ~a;                    // NOT
    3'b110: result <= a << 1;                // SHIFT L
    3'b111: result <= a >> 1;                // SHIFT R
    default: result <= 8'b0; 
    endcase
    end
end

assign zero = (result == 8'b0);

endmodule 