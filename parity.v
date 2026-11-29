module even_parity_generator (
    input  [2:0] data_in,
    output       parity_out
);
    wire stage1;
    assign stage1     = data_in[0] ^ data_in[1];
    assign parity_out = stage1 ^ data_in[2];

endmodule

module odd_parity_generator (
    input  [2:0] data_in,
    output       parity_out
);
    wire stage1;
    assign stage1     = data_in[0] ^ data_in[1];
    assign parity_out = ~(stage1 ^ data_in[2]);

endmodule



module even_parity_checker (
    input  [2:0] data_in,
    input        parity_in,
    output       error_out
);
    wire stage1, stage2;
    assign stage1     = data_in[0] ^ data_in[1];
    assign stage2     = stage1 ^ data_in[2];
    assign error_out  = stage2 ^ parity_in;

endmodule

module odd_parity_checker (
    input  [2:0] data_in,
    input        parity_in,
    output       error_out
);
    wire stage1, stage2, total_xor;

    assign stage1     = data_in[0] ^ data_in[1];
    assign stage2     = stage1 ^ data_in[2];
    assign total_xor  = stage2 ^ parity_in;
    assign error_out  = ~total_xor;

endmodule
