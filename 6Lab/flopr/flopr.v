module flopr(input logic clk,
    input logic reset,
    input logic d,
    output logic q
);
// synchronous reset

always_ff @(posedge clk)
    begin
    if (reset)
        q <= 1'b0;
    else
        q <= d;
    end
endmodule