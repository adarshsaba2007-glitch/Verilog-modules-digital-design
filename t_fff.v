module t_fff(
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
            q <= ~q;   // Toggle state when T is high
        else
            q <= q;    // Hold state when T is low
    end
endmodule