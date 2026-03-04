

module full_sum( 
    output logic SUM, output logic  C_OUT, 
    input logic A, input logic B, input logic C_IN);

    assign SUM = A ^ B ^ C_IN;
    assign C_OUT = (A&B) ^ (B&C_IN) ^ (A&C_IN);

endmodule

module mult_sum(
    output logic [3:0] SUM, 
    output logic C_OUT,
    input logic [3:0] A, 
    input logic [3:0] B, 
    input logic C_IN 
    
);

logic c1, c2, c3;

full_sum l0(.SUM(SUM[0]), .C_OUT(c1), .A(A[0]), .B(B[0]), .C_IN(C_IN));
full_sum l1(.SUM(SUM[1]), .C_OUT(c2), .A(A[1]), .B(B[1]), .C_IN(c1));
full_sum l2(.SUM(SUM[2]), .C_OUT(c3), .A(A[2]), .B(B[2]), .C_IN(c2));
full_sum l3(.SUM(SUM[3]), .C_OUT(C_OUT), .A(A[3]), .B(B[3]), .C_IN(c3));



endmodule