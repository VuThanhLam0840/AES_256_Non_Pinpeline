module mux2to1_128 #(
    parameter WIDTH = 128 
)(
    input wire [WIDTH-1 : 0] a,b,
    input wire sel,
    output  [WIDTH-1 : 0] out
);
    assign out = (sel) ? b : a;
    
endmodule