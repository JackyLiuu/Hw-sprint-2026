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
    
    task check;
        input [2:0] op;
        input [7:0] aa, bb, exp;
        input exp_carry, exp_ovf;
        begin
            opcode = op; a = aa; b = bb;
            @(posedge clk); #1;
            if (result === exp && carry === exp_carry && overflow === exp_ovf
                && zero === (exp == 8'b0)) begin
                pass = pass + 1;
                $display("PASS op=%b a=%0d b=%0d result=%0d", op, aa, bb, result);
            end else begin
                fail = fail + 1;
                $display("FAIL op=%b a=%0d b=%0d got=%0d carry=%b ovf=%b exp=%0d",
                        op, aa, bb, result, carry, overflow, exp);
            end
        end
    endtask

    always #5 clk = ~clk; //flips clk every 5ns forever, with each cycle being 10ns

    initial begin //runs once with initial
        clk = 0; reset = 1; a = 0; b = 0; opcode = 0;
        pass = 0; fail = 0;

        @(posedge clk); #1;
        reset = 0;
        check(3'b000, 8'd3,   8'd4,   8'd7,   1'b0, 1'b0); // ADD
        check(3'b001, 8'd10,  8'd3,   8'd7,   1'b0, 1'b0); // SUB
        check(3'b010, 8'hF0,  8'h3C,  8'h30,  1'b0, 1'b0); // AND
        check(3'b011, 8'hF0,  8'h3C,  8'hFC,  1'b0, 1'b0); // OR
        check(3'b100, 8'hF0,  8'h3C,  8'hCC,  1'b0, 1'b0); // XOR
        check(3'b101, 8'h0F,  8'd0,   8'hF0,  1'b0, 1'b0); // NOT
        check(3'b110, 8'h81,  8'd0,   8'h02,  1'b0, 1'b0); // SHL
        check(3'b111, 8'h81,  8'd0,   8'h40,  1'b0, 1'b0); // SHR
        check(3'b000, 8'd255, 8'd1,   8'd0,   1'b1, 1'b0); // ADD carry+zero
        check(3'b000, 8'd100, 8'd100, 8'hC8,  1'b0, 1'b1); // ADD overflow
        check(3'b001, 8'd5,   8'd5,   8'd0,   1'b0, 1'b0); // SUB zero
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