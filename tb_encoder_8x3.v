`timescale 1ns / 1ps

module tb_encoder_8x3;

 
    reg [7:0] d;

    
    wire [2:0] y_dataflow;
    wire [2:0] y_behavioral;
    wire [2:0] y_structural;

    
    encoder_8x3_dataflow uut_df (
        .d(d),
        .y(y_dataflow)
    );

    
    encoder_8x3_behavioral uut_beh (
        .d(d),
        .y(y_behavioral)
    );

   
    encoder_8x3_structural uut_str (
        .d(d),
        .y(y_structural)
    );

    
    integer i;
    initial begin
        
        d = 8'b00000000;
        #10;

        
        d = 8'b00000001; #10;
        d = 8'b00000010; #10;
        d = 8'b00000100; #10;
        d = 8'b00001000; #10;
        d = 8'b00010000; #10;
        d = 8'b00100000; #10;
        d = 8'b01000000; #10;
        d = 8'b10000000; #10;


        d = 8'b10101010; #10; // Highest bit is d[7]
        d = 8'b00111000; #10; // Highest bit is d[5]
        d = 8'b00000110; #10; // Highest bit is d[2]


        for (i = 0; i < 16; i = i + 1) begin
            d = i[7:0];
            #10;
        end

        
        $finish;
    end

    
    initial begin
        $monitor("Time=%0t ns | Input d=%b | y_df=%b | y_beh=%b | y_str=%b", 
                 $time, d, y_dataflow, y_behavioral, y_structural);
    end

endmodule