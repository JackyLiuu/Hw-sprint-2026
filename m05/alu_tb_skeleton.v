`timescale 1ns/1ps
module alu_tb; 
    reg clk, reset; 
    reg [7:0] a,b; 
    reg [2:0] opcode; 
    wire [7:0] result; 
    wire carry, overflow, zero; 
    integer pass,fail; 

    top_module dut (.clk(clk), .reset(reset), .a(a), .b(b),
        .opcode(opcode), .result(result), .carry(carry),
        .overflow(overflow), .zero(zero));

    always #5 clk = ~clk; //flips clk every 5ns forever, with each cycle being 10ns

    initial begin //runs once with initial
        clk = 0; reset = 1; a = 0; b = 0; opcode = 0;
        pass = 0; fail = 0;
        @(posedge clk); #1; //first rising edge 5ns & 1ns settle
        reset = 0; //we need to force reset to 1 as the FF starts as unknown. 
        //Having a clear with reset = 0 before everything starts help clear that. 

        a = 8'd3; b = 8'd4; opcode = 3'b000;         // ADD 3+4=7

        @(posedge clk); #1; //next rising at 15ns, ALU sees 3 + 4, result = 7
        if (result === 8'd7) begin
         pass = pass + 1; 
         $display("PASS ADD"); 
        end

        else begin 
        fail = fail + 1; 
        $display("FAIL ADD got %d", result); 
        end

        $display("pass=%0d fail=%0d", pass, fail);
        $finish;
    end
endmodule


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