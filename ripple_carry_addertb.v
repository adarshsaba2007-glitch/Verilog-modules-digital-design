`timescale 1ns / 1ps

module tb_rca_8bit;

    
    reg [7:0] a;
    reg [7:0] b;
    reg cin;

    
    wire [7:0] sum;
    wire cout;

    
    rca_8bit uut (
        .a(a), 
        .b(b), 
        .cin(cin), 
        .sum(sum), 
        .cout(cout)
    );

    initial begin
        
        a = 8'h00;
        b = 8'h00;
        cin = 1'b0;

        
        #10;
        
        $display("Time\t\t a\t b\t cin\t|\t cout sum\t expected (cout:sum)");
        $display("------------------------------------------------------------------");

        
        a = 8'd0;   b = 8'd0;   cin = 1'b0; #10;
        $display("%0t ns\t %d\t %d\t %b\t|\t %b    %d", $time, a, b, cin, cout, sum);

        a = 8'd15;  b = 8'd10;  cin = 1'b0; #10;
        $display("%0t ns\t %d\t %d\t %b\t|\t %b    %d", $time, a, b, cin, cout, sum);

        
        a = 8'd20;  b = 8'd30;  cin = 1'b1; #10;
        $display("%0t ns\t %d\t %d\t %b\t|\t %b    %d", $time, a, b, cin, cout, sum);

     
        a = 8'd120; b = 8'd130; cin = 1'b0; #10;
        $display("%0t ns\t %d\t %d\t %b\t|\t %b    %d", $time, a, b, cin, cout, sum);

        
        a = 8'hFF;  b = 8'h01;  cin = 1'b0; #10;
        $display("%0t ns\t %d\t %d\t %b\t|\t %b    %d", $time, a, b, cin, cout, sum);

        
        a = 8'hFF;  b = 8'hFF;  cin = 1'b1; #10;
        $display("%0t ns\t %d\t %d\t %b\t|\t %b    %d", $time, a, b, cin, cout, sum);

        
        $finish;
    end
endmodule