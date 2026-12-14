module top_module( 
    input a, b, sel,
    output out ); 
    assign out = sel == 0 ? a : b;
endmodule

// OR
// module top_module( input a,b,sel, output out );
// always(*) begin 
//    if(sel == 0) out = a;
//    else out = b;
// end
// endmodule