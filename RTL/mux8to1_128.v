module mux8to1_128 #(
    parameter WIDTH = 128 
)(
    input wire [WIDTH-1 : 0] a,b,c,d,e,f,g,h,
    input wire [2:0] sel,
    output reg [WIDTH-1 : 0] out
);
    always @(sel or a or b or c or d or e or f or g or h) 
    begin 
        case(sel)
            3'b000 : out = a;
            3'b001 : out = b;
            3'b010 : out = c;
            3'b011 : out = d;
            3'b100 : out = e;
            3'b101 : out = f;
            3'b110 : out = g;
            3'b111 : out =h;
        default : out = {WIDTH{1'b0}};  
        endcase
    end
  
endmodule