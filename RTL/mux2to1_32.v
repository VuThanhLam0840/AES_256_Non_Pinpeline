module mux2to1_32 #(
    parameter WIDTH = 32 
)(
    input wire [WIDTH-1 : 0] a,b,
    input wire sel,
    output  [WIDTH-1 : 0] out
);
    assign out = (sel) ? b : a;
    
endmodule