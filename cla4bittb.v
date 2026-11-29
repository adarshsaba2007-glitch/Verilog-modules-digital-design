
`timescale 1ns / 1ps

module tb_cla_4bit;

    
    reg  [3:0] A;
    reg  [3:0] B;
    reg        Cin;
    wire [3:0] S;
    wire       Cout;

   
    reg  [4:0] expected;
    integer    i;
    integer    errors;

    
    cla_4bit uut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .S(S),
        .Cout(Cout)
    );

    initial begin
        A      = 4'd0;
        B      = 4'd0;
        Cin    = 1'b0;
        errors = 0;

        
        for (i = 0; i < 512; i = i + 1) begin
            {A, B, Cin} = i[8:0];
            expected    = A + B + Cin;

            #10; 

            if ({Cout, S} !== expected) begin
                $display("ERROR at t=%0t: A=%b (%0d), B=%b (%0d), Cin=%b -> Got Cout=%b, S=%b (%0d), Expected Cout=%b, S=%b (%0d)",
                         $time, A, A, B, B, Cin, Cout, S, {Cout, S}, expected[4], expected[3:0], expected);
                errors = errors + 1;
            end
        end

        if (errors == 0) begin
            $display("PASS: All 512 test cases matched expected results.");
        end else begin
            $display("FAIL: %0d error(s) detected out of 512 test cases.", errors);
        end

        #10;
        $finish;
    end

endmodule
