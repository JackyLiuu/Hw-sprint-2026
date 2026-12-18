module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    wire [7:0] q1;
    wire [7:0] q2;
    wire [7:0] q3; 
    
    my_dff8 instance1(clk, d, q1);
    my_dff8 instance2(clk, q1, q2);
    my_dff8 instance3(clk, q2, q3);
    
    always @(*) begin
        if(sel == 2'b00) q = d;
        else if(sel == 2'b01) q = q1;
        else if(sel == 2'b10) q = q2;
        else q = q3;
    end
endmodule

module my_dff8 (input clk, input [7:0] d, output reg [7:0] q);
    always @(posedge clk)
        q <= d;
endmodule
 