`timescale 1ns / 1ps

module encoder_8x3_structural (
    input [7:0] d,
    output [2:0] y
);

    or g2 (y[2], d[4], d[5], d[6], d[7]);
    or g1 (y[1], d[2], d[3], d[6], d[7]);
    or g0 (y[0], d[1], d[3], d[5], d[7]);

endmodule