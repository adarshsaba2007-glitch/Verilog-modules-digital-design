`timescale 1ns / 1ps

module decoder3to8_tb;
    reg a, b, c;
    wire y0, y1, y2, y3, y4, y5, y6, y7;

    
    decoder3to8 uut (
        .a(a), .b(b), .c(c),
        .y0(y0), .y1(y1), .y2(y2), .y3(y3),
        .y4(y4), .y5(y5), .y6(y6), .y7(y7)
    );

    initial begin
        $monitor("Time=%0t | a=%b b=%b c=%b | y7-y0=%b%b%b%b%b%b%b%b", 
                 $time, a, b, c, y7, y6, y5, y4, y3, y2, y1, y0);
                 
        a=0; b=0; c=0; #10;
        a=0; b=0; c=1; #10;
        a=0; b=1; c=0; #10;
        a=0; b=1; c=1; #10;
        a=1; b=0; c=0; #10;
        a=1; b=0; c=1; #10;
        a=1; b=1; c=0; #10;
        a=1; b=1; c=1; #10;
        $finish;
    end
endmodule