module counter4 (
    input  logic        clk,
    input  logic        reset,
    input  logic [3:0]  reset_val,
    input  logic        enable,
    input  logic        load,
    input  logic [3:0]  data,
    output logic [3:0]  q,
    output logic        carry
);
    always_ff @(posedge clk or posedge reset) begin
        if      (reset)  q <= reset_val;
        else if (load)   q <= data;
        else if (enable) q <= q + 4'd1;
    end

    assign carry = (q == 4'hF) && enable;
endmodule


module counter_v4 (
    input  logic        clk,
    input  logic        reset,
    output logic [8:0]  q,
    output logic        ol
);
    localparam [3:0] S0_START = 4'b1011;
    localparam [3:0] S1_START = 4'b0001;
    localparam [3:0] S2_START = 4'b0000;

    logic [3:0] q0, q1, q2;
    logic carry0, carry1;
    logic do_load;

    assign q       = {q2[0], q1, q0};
    assign ol      = (q == 9'd257);
    assign do_load = (q == 9'd257);

    counter4 stage0 (
        .clk(clk), .reset(reset), .reset_val(S0_START),
        .enable(!do_load),
        .load(do_load), .data(S0_START),
        .q(q0), .carry(carry0)
    );

    counter4 stage1 (
        .clk(clk), .reset(reset), .reset_val(S1_START),
        .enable(carry0 && !do_load),
        .load(do_load), .data(S1_START),
        .q(q1), .carry(carry1)
    );

    counter4 stage2 (
        .clk(clk), .reset(reset), .reset_val(S2_START),
        .enable(carry1 && !do_load),
        .load(do_load), .data(S2_START),
        .q(q2), .carry()
    );

endmodule
