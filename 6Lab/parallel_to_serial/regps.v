module mux (
    output logic out,
    input logic [1:0] data,
    input logic control
);

    assign out = (control) ? data[1] : data[0];
endmodule

module flop(
    input logic clk,
    input logic d,
    output logic q
);
    always_ff @(posedge clk)
    begin
        q <= d;
    end
endmodule

module regps(
    output logic S_out,
    input logic Load,
    input logic clk,
    input logic [3:0] Data
);

logic [2:0] fl_to_mux;
logic [3:0] mux_to_fl;


mux mx1(.out(mux_to_fl[0]), . data({Data[0],1'b0}), .control(Load));
flop fl1(.clk(clk), .d(mux_to_fl[0]), .q(fl_to_mux[0]));

mux mx2(.out(mux_to_fl[1]), . data({Data[1],fl_to_mux[0]}), .control(Load));
flop fl2(.clk(clk), .d(mux_to_fl[1]), .q(fl_to_mux[1]));

mux mx3(.out(mux_to_fl[2]), . data({Data[2],fl_to_mux[1]}), .control(Load));
flop fl3(.clk(clk), .d(mux_to_fl[2]), .q(fl_to_mux[2]));

mux mx4(.out(mux_to_fl[3]), . data({Data[3],fl_to_mux[2]}), .control(Load));
flop fl4(.clk(clk), .d(mux_to_fl[3]), .q(S_out));


endmodule