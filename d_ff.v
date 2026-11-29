
// 1. D Flip-Flop

module d_ff (
    input clk,
    input rst,
    input d,
    output reg q,
    output qbar
);
    assign qbar = ~q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule


// 2. T Flip-Flop

module t_fff (
    input clk,
    input rst,
    input t,
    output reg q,
    output qbar
);
    assign qbar = ~q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else if (t)
            q <= ~q;   
        else
            q <= q;    
    end
endmodule


// 3. JK Flip-Flop

module jk_ff (
    input clk,
    input rst,
    input j,
    input k,
    output reg q,
    output qbar
);
    assign qbar = ~q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q <= q;     
                2'b01: q <= 1'b0;   
                2'b10: q <= 1'b1;   
                2'b11: q <= ~q;     
            endcase
        end
    end
endmodule


// 4. SR Flip-Flop

module sr_ff (
    input clk,
    input rst,
    input s,
    input r,
    output reg q,
    output qbar
);
    assign qbar = ~q;

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else begin
            case ({s, r})
                2'b00: q <= q;     
                2'b01: q <= 1'b0;   
                2'b10: q <= 1'b1;   
                2'b11: q <= 1'bx;   
            endcase
        end
    end
endmodule


// 5. Top-Level Module 

module top_all_ff (
    input clk,
    input rst,
    input d,
    input t,
    input j,
    input k,
    input s,
    input r,
    output q_d, output qbar_d,
    output q_t, output qbar_t,
    output q_jk, output qbar_jk,
    output q_sr, output qbar_sr
);
    d_ff  uut_d  (.clk(clk), .rst(rst), .d(d), .q(q_d), .qbar(qbar_d));
    t_fff uut_t  (.clk(clk), .rst(rst), .t(t), .q(q_t), .qbar(qbar_t));
    jk_ff u_jk   (.clk(clk), .rst(rst), .j(j), .k(k), .q(q_jk), .qbar(qbar_jk));
    sr_ff u_sr   (.clk(clk), .rst(rst), .s(s), .r(r), .q(q_sr), .qbar(qbar_sr));

endmodule