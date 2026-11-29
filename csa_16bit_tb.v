`timescale 1ns / 1ps

module csa_16bit_tb;

    
    reg [15:0] A;
    reg [15:0] B;
    reg cin;

    
    wire [15:0] sum;
    wire cout;

    
    csa_16bit uut (
        .A(A),
        .B(B),
        .Cin(cin),
        .Sum(sum),
        .Cout(cout)
    );

    initial begin
        
        $monitor("Time=%0t | A=%d B=%d cin=%b | sum=%d cout=%b", $time, A, B, cin, sum, cout);
       
        
        A = 16'd15;  B = 16'd10;  cin = 1'b0;
        #10;
       
        
        A = 16'd200; B = 16'd300; cin = 1'b1;
        #10;
       
        
        A = 16'hFFFF; B = 16'h0001; cin = 1'b0;
        #10;
       
        
        A = 16'hFFFF; B = 16'hFFFF; cin = 1'b1;
        #10;
end

endmodule