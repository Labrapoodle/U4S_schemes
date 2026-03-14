module encoder ( 
  output logic [1:0] pezultat, 
  input logic [3:0] dannble 
);
  always_comb begin 
    case (dannble) 
      4'b0001: pezultat = 2'b00; 
      4'b0010: pezultat = 2'b01; 
      4'b0100: pezultat = 2'b10; 
      4'b1000: pezultat = 2'b11; 
      default: pezultat = 2'bxx; 
    endcase 
  end 
endmodule