module parity_tb();

    reg [2:0] data_in;

    wire even_p;
    wire odd_p;

    wire even_error;
    wire odd_error;

    even_parity_generator gen_even (
        .data_in(data_in),
        .parity_out(even_p)
    );

    even_parity_checker chk_even (
        .data_in(data_in),
        .parity_in(even_p),
        .error_out(even_error)
    );

    odd_parity_generator gen_odd (
        .data_in(data_in),
        .parity_out(odd_p)
    );

    odd_parity_checker chk_odd (
        .data_in(data_in),
        .parity_in(odd_p),
        .error_out(odd_error)
    );

    initial begin
        data_in = 3'b000; #10;
        data_in = 3'b001; #10;
        data_in = 3'b010; #10;
        data_in = 3'b011; #10;
        data_in = 3'b100; #10;
        data_in = 3'b101; #10;
        data_in = 3'b110; #10;
        data_in = 3'b111; #10;

        $stop;
    end

    initial begin
        $monitor("Time=%0t ns | Data=%b | Even Parity=%b (Error=%b) | Odd Parity=%b (Error=%b)",
                 $time, data_in, even_p, even_error, odd_p, odd_error);
    end
endmodule
