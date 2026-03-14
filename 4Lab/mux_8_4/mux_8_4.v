module mux_8_4(
    output logic [7:0] OUT,
    input logic [7:0] IN_3, 
    input logic [7:0] IN_2,
    input logic [7:0] IN_1,
    input logic [7:0] IN_0,
    input logic [1:0] sel
);

always_comb begin
    case (sel)
        2'b00: OUT = IN_0;
        2'b01: OUT = IN_1;
        2'b10: OUT = IN_2;
        2'b11: OUT = IN_3;
        default: OUT = 0;
    endcase
end
endmodule