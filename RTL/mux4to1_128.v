module mux4to1_128 #(
    parameter WIDTH = 128 
)(
    input wire [WIDTH-1 : 0] a,b,c,d,
    input wire [1:0] sel,
    output reg [WIDTH-1 : 0] out
);
    always @(sel or a or b or c or d) 
    begin 
        case(sel)
            2'b00 : out = a;
            2'b01 : out = b;
            2'b10 : out = c;
            2'b11 : out = d;
        default : out = {WIDTH{1'b0}};  
        endcase
    end
  
endmodule