   module top_module (
    input clk,
    input w, R, E, L,
    output Q
);
    
    always @(posedge clk) begin 
        if(E) begin
            if(L) Q <= R;
            if(L==0) Q <= w;
                end
        if(E==0) begin
            if(L) Q <= R;
            if(L==0) Q <= Q;
            end
    end
endmodule

/* module top_module (
    input clk,
    input w, R, E, L,
    output reg Q
);
    always @(posedge clk) begin
        if (L)      Q <= R;   // load wins
        else if (E) Q <= w;   // shift
        // else: no assignment = hold
    end
endmodule */