module mux_8_2(
    output logic [7:0] OUT,
    input logic [7:0] IN_1, 
    input logic [7:0] IN_0,
    input logic sel
);

always_comb begin
    case (sel)
        1'b0: OUT = IN_0;
        1'b1: OUT = IN_1;
        default: OUT = 8'b00000000;
    endcase
end
endmodule