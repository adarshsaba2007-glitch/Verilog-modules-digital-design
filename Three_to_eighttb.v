`timescale 1ns / 1ps

module three_to_eightTb;
reg a;
reg b;
reg c;
wire y0;
wire y1;
wire y2;
wire y3;
wire y4;
wire y5;
wire y6;
wire y7;

three_to_eight_decoder uut(
    .a(a),
    .b(b),
    .c(c),
    .y0(y0),
    .y1(y1),
    .y2(y2),
    .y3(y3),
    .y4(y4),
    .y5(y5),
    .y6(y6),
    .y7(y7)
);

initial begin
$monitor("Time=%0t,a=%b,b=%b,c=%b,y0=%b,y1=%b,y2=%b,y3=%b,y4=%b,y5=%b,y6=%b,y7=%b",$time,a,b,c,y0,y1,y2,y3,y4,y5,y6,y7);
    a=1'b0 ; b=1'b0 ; c=1'b0; #10;
    a=1'b0 ; b=1'b0 ; c=1'b1; #10;
    a=1'b0 ; b=1'b1 ; c=1'b0; #10;
    a=1'b0 ; b=1'b1 ; c=1'b1; #10;
    a=1'b1 ; b=1'b0 ; c=1'b0; #10;
    a=1'b1 ; b=1'b0 ; c=1'b1; #10;
    a=1'b1 ; b=1'b1 ; c=1'b0; #10;
    a=1'b1 ; b=1'b1 ; c=1'b1; #10;  
$finish;
end
endmodule