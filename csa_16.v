
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (cin & (a ^ b));
endmodule


module rca_4bit(
    input [3:0] A,
    input [3:0] B,
    input cin,
    output [3:0] sum,
    output cout
);
    wire c1, c2, c3;

    full_adder fa0 (A[0], B[0], cin, sum[0], c1);
    full_adder fa1 (A[1], B[1], c1,  sum[1], c2);
    full_adder fa2 (A[2], B[2], c2,  sum[2], c3);
    full_adder fa3 (A[3], B[3], c3,  sum[3], cout);
endmodule


module csa_16bit(
    input [15:0] A,
    input [15:0] B,
    input Cin,
    output [15:0] Sum,
    output Cout
);
    
    wire c1, c2, c3;
   
    
    wire [3:0] sum1_c0, sum1_c1;
    wire cout1_c0, cout1_c1;

    
    wire [3:0] sum2_c0, sum2_c1;
    wire cout2_c0, cout2_c1;

   
    wire [3:0] sum3_c0, sum3_c1;
    wire cout3_c0, cout3_c1;

    
    rca_4bit block0 (
        .A(A[3:0]), .B(B[3:0]), .cin(Cin),
        .sum(Sum[3:0]), .cout(c1)
    );

    
    rca_4bit block1_0 (.A(A[7:4]), .B(B[7:4]), .cin(1'b0), .sum(sum1_c0), .cout(cout1_c0));
    rca_4bit block1_1 (.A(A[7:4]), .B(B[7:4]), .cin(1'b1), .sum(sum1_c1), .cout(cout1_c1));
   
    
    assign Sum[7:4] = (c1 == 1'b0) ? sum1_c0  : sum1_c1;
    assign c2       = (c1 == 1'b0) ? cout1_c0 : cout1_c1;

    
    rca_4bit block3_0 (.A(A[15:12]), .B(B[15:12]), .cin(1'b0), .sum(sum3_c0), .cout(cout3_c0));
    rca_4bit block3_1 (.A(A[15:12]), .B(B[15:12]), .cin(1'b1), .sum(sum3_c1), .cout(cout3_c1));
   
    
    assign Sum[15:12] = (c3 == 1'b0) ? sum3_c0  : sum3_c1;
    assign Cout       = (c3 == 1'b0) ? cout3_c0 : cout3_c1;

endmodule
