`timescale 1ns / 1ps

//dataflow
module three_to_eight_decoder(
    input a,
    input b,
    input c,
    output y0,
    output y1,
    output y2,
    output y3,
    output y4,
    output y5,
    output y6,
    output y7
    );
assign y0=(~a)&(~b)&(~c);
assign y1=(~a)&(~b)&(c);
assign y2=(~a)&(b)&(~c);
assign y3=(~a)&(b)&(c);
assign y4=(a)&(~b)&(~c);
assign y5=(a)&(~b)&(c);
assign y6=(a)&(b)&(~c);
assign y7=(a)&(b)&(c);

   
endmodule*/

//behavioural

`timescale 1ns / 1ps

module three_to_eight_decoder (
    input a,
    input b,
    input c,
    output reg y0, output reg y1, output reg y2, output reg y3,
    output reg y4, output reg y5, output reg y6, output reg y7
);
    always @(*) begin
        
        {y0, y1, y2, y3, y4, y5, y6, y7} = 8'b0000_0000;
        
        
        case ({a, b, c})
            3'b000: y0 = 1'b1;
            3'b001: y1 = 1'b1;
            3'b010: y2 = 1'b1;
            3'b011: y3 = 1'b1;
            3'b100: y4 = 1'b1;
            3'b101: y5 = 1'b1;
            3'b110: y6 = 1'b1;
            3'b111: y7 = 1'b1;
        endcase
    end
endmodule


//structural
`timescale 1ns / 1ps

module three_to_eight_decoder (
    input a,
    input b,
    input c,
    output y0, y1, y2, y3,
    output y4, y5, y6, y7
);
    wire a_n, b_n, c_n;

   
    not (a_n, a);
    not (b_n, b);
    not (c_n, c);

   
    and (y0, a_n, b_n, c_n);
    and (y1, a_n, b_n, c  );
    and (y2, a_n, b  , c_n);
    and (y3, a_n, b  , c  );
    and (y4, a  , b_n, c_n);
    and (y5, a  , b_n, c  );
    and (y6, a  , b  , c_n);
    and (y7, a  , b  , c  );
endmodule