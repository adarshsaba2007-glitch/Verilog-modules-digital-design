module cla_4bit(
    input  [3:0] A,
    input  [3:0] B,
    input        Cin,
    output [3:0] S,
    output       Cout
);

wire [3:0] P;
wire [3:0] G;

wire C1, C2, C3, C4;



wire C20;
wire C21;

wire C30;
wire C31;
wire C32;

wire C40;
wire C41;
wire C42;
wire C43;




assign P = A ^ B;
assign G = A & B;




assign C20 = P[0] & Cin;
assign C1  = G[0] | C20;




assign C21 = P[1] & G[0];

wire C2_temp;
assign C2_temp = P[1] & P[0] & Cin;

assign C2 = G[1] | C21 | C2_temp;



assign C30 = P[2] & G[1];

assign C31 = P[2] & P[1] & G[0];

assign C32 = P[2] & P[1] & P[0] & Cin;

assign C3 = G[2] | C30 | C31 | C32;


/* C4 */

assign C40 = P[3] & G[2];

assign C41 = P[3] & P[2] & G[1];

assign C42 = P[3] & P[2] & P[1] & G[0];

assign C43 = P[3] & P[2] & P[1] & P[0] & Cin;

assign C4 = G[3] | C40 | C41 | C42 | C43;




full_adder h0(
    .a(A[0]),
    .b(B[0]),
    .cin(Cin),
    .sum(S[0]),
    .cout()
);

full_adder h1(
    .a(A[1]),
    .b(B[1]),
    .cin(C1),
    .sum(S[1]),
    .cout()
);

full_adder h2(
    .a(A[2]),
    .b(B[2]),
    .cin(C2),
    .sum(S[2]),
    .cout()
);

full_adder h3(
    .a(A[3]),
    .b(B[3]),
    .cin(C3),
    .sum(S[3]),
    .cout()
);

assign Cout = C4;

endmodule