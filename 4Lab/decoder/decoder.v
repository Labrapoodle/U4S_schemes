module decoder ( 
  output logic [3:0] pezultat, 
  input logic [1:0] dannble 
  
);
  always_comb begin 
    case (dannble) 
      2'b00: pezultat = 4'b0001; 
      2'b01: pezultat = 4'b0010; 
      2'b10: pezultat = 4'b0100; 
      2'b11: pezultat = 4'b1000; 
      default: pezultat = 4'bxxxx; 
    endcase 
  end 
endmodule