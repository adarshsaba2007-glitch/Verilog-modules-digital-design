module all_ff_tb();
    reg clk;
    reg rst;
    reg d;
    reg t;
    reg j, k;
    reg s, r;
    wire q_d, qbar_d;
    wire q_t, qbar_t;
    wire q_jk, qbar_jk;
    wire q_sr, qbar_sr;

    d_ff  uut_d  (.clk(clk), .rst(rst), .d(d), .q(q_d), .qbar(qbar_d));
    t_fff  uut_t  (.clk(clk), .rst(rst), .t(t), .q(q_t), .qbar(qbar_t));
    jk_ff u_jk (.clk(clk), .rst(rst), .j(j), .k(k), .q(q_jk), .qbar(qbar_jk));
    sr_ff u_sr (.clk(clk), .rst(rst), .s(s), .r(r), .q(q_sr), .qbar(qbar_sr));

    initial clk = 1'b0;
    always #10 clk = ~clk;

    initial begin
        $monitor("Time=%0t ns | rst=%b || D: d=%b q=%b | T: t=%b q=%b | JK: j=%b k=%b q=%b | SR: s=%b r=%b q=%b", 
                 $time, rst, d, q_d, t, q_t, j, k, q_jk, s, r, q_sr);

        rst = 1'b1;
        d = 0; t = 0; j = 0; k = 0; s = 0; r = 0;
        
        #25;
        rst = 1'b0;

       // Test for D Flip-Flop
       #20; d = 1'b1;
       #20; d = 1'b0;

        // Test for T (Toggle) Flip-Flop
        #20; t = 1'b1;
        #20; t = 1'b0;

        // Test for JK Flip-Flop (Set, Reset, Toggle)
        #20; j = 1'b1; k = 1'b0; // Set
        #20; j = 1'b0; k = 1'b1; // Reset
        #20; j = 1'b1; k = 1'b1; // Toggle

        // Test for SR Flip-Flop (Set, Reset, Hold)
        #20; s = 1'b1; r = 1'b0; // Set
        #20; s = 1'b0; r = 1'b1; // Reset
        #20; s = 1'b0; r = 1'b0; // Hold

        #30;
        $stop;
    end

endmodule