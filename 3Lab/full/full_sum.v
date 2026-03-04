module full_sum( 
    output logic SUM, output logic  C_OUT, 
    input logic A, input logic B, input logic C_IN);

assign SUM = A ^ B ^ C_IN;
assign C_OUT = (A&B) ^ (B&C_IN) ^ (A&C_IN);

endmodule