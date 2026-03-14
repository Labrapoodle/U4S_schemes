module mux (
    output logic out,
    input logic [1:0] data,
    input logic control
);

always_comb begin
    case (control)
        1'b0: out = data & 1;
        1'b1: out = data >> 1;
        default: out = 1'bx;
    endcase
end
endmodule