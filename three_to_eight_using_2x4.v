//behavioural
`timescale 1ns / 1ps

module decoder2to4_behav (
    input a,
    input b,
    input enable,
    output reg y0, output reg y1, output reg y2, output reg y3
);
    always @(*) begin
        {y0, y1, y2, y3} = 4'b0000;
        if (enable) begin
            case ({a, b})
                2'b00: y0 = 1'b1;
                2'b01: y1 = 1'b1;
                2'b10: y2 = 1'b1;
                2'b11: y3 = 1'b1;
            endcase
        end
    end
endmodule

module decoder3to8 (
    input a, input b, input c,
    output y0, output y1, output y2, output y3,
    output y4, output y5, output y6, output y7
);
    decoder2to4_behav dec_lower (.a(b), .b(c), .enable(~a), .y0(y0), .y1(y1), .y2(y2), .y3(y3));
    decoder2to4_behav dec_upper (.a(b), .b(c), .enable( a), .y0(y4), .y1(y5), .y2(y6), .y3(y7));
endmodule 

//dataflow
`timescale 1ns / 1ps

module decoder2to4_gate (
    input a,
    input b,
    input enable,
    output y0, output y1, output y2, output y3
);
    wire a_n, b_n;

    not (a_n, a);
    not (b_n, b);

    and (y0, enable, a_n, b_n);
    and (y1, enable, a_n, b  );
    and (y2, enable, a  , b_n);
    and (y3, enable, a  , b  );
endmodule

module decoder3to8 (
    input a, input b, input c,
    output y0, output y1, output y2, output y3,
    output y4, output y5, output y6, output y7
);
    wire a_n;
    not (a_n, a);

    decoder2to4_gate dec_lower (b, c, a_n, y0, y1, y2, y3);
    decoder2to4_gate dec_upper (b, c, a  , y4, y5, y6, y7);
endmodule 

//structural
`timescale 1ns / 1ps

// 2-to-4 Decoder with Enable
module decoder2to4 (
    input a,
    input b,
    input enable,
    output y0,
    output y1,
    output y2,
    output y3
);
    assign y0 = enable & (~a) & (~b);
    assign y1 = enable & (~a) & (b);
    assign y2 = enable & (a) & (~b);
    assign y3 = enable & (a) & (b);
endmodule

// Top-Level 3-to-8 Decoder
module decoder3to8 (
    input a, 
    input b,
    input c, 
    output y0, output y1, output y2, output y3,
    output y4, output y5, output y6, output y7
);
    wire enable_lower;
    wire enable_upper;

    assign enable_lower = ~a; 
    assign enable_upper =  a; 

    // Lower 2-to-4 decoder for outputs y0-y3
    decoder2to4 dec_lower (
        .a(b),
        .b(c),
        .enable(enable_lower),
        .y0(y0), .y1(y1), .y2(y2), .y3(y3)
    );

    // Upper 2-to-4 decoder for outputs y4-y7
    decoder2to4 dec_upper (
        .a(b),
        .b(c),
        .enable(enable_upper),
        .y0(y4), .y1(y5), .y2(y6), .y3(y7)
    );
endmodule