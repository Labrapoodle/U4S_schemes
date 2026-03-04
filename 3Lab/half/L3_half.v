module L3_half( output logic SUM, output logic C_out, input logic A, input logic B);

assign SUM = A ^ B;
assign C_out = A & B;

endmodule