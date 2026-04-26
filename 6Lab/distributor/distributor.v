module flopr(
    output logic  q,
    input logic clk,
    input logic reset,
    input logic d
);

always_ff @(posedge clk)
    begin
        if(reset) q <= 1'b0;
        else q <= d;
    end

endmodule

module distributor(
    output logic [3:0] Q,
    input logic clk,
    input logic reset
);

logic d;
assign d = ~Q[0] & ~Q[1] & ~Q[2] & ~Q[3];


flopr uut_1(.clk(clk), .reset(reset), .q(Q[0]), .d(d));
flopr uut_2(.clk(clk), .reset(reset), .q(Q[1]), .d(Q[0]));
flopr uut_3(.clk(clk), .reset(reset), .q(Q[2]),.d(Q[1]));
flopr uut_4(.clk(clk), .reset(reset), .q(Q[3]), .d(Q[2]));


endmodule