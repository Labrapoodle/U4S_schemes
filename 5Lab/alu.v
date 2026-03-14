module alu(
    input logic [3:0] operandA, operandB,
    input logic [2:0] funcsel,
    output logic [3:0] result,
    output logic ifZero,
    output logic ifNegative
);

logic [3:0] maybeinvertedB;
assign maybeinvertedB = operandB ^ {4{funcsel[2]}};

logic [3:0] sum;
assign sum = operandA + maybeinvertedB + funcsel[2] ;



logic slt_bit;
assign slt_bit = funcsel[2];

logic slt_result;
assign slt_result = sum[3];

logic [1:0] slice;
assign slice = funcsel[1:0]; 

always_comb begin
    case (slice)
    2'b00: result = operandA & maybeinvertedB;
    2'b01: result = operandA | maybeinvertedB;
    2'b10: result = sum ;
    2'b11: result = (slt_bit) ? {3'b000, slt_result} : 4'bxxxx;
    endcase

    ifZero = (result === 4'b0000) ? 1'b1 : 1'b0;

    if (result === 4'bxxxx)
    begin
        ifNegative =  1'bx;
    end else
    begin
        ifNegative = (result >> 3) & 1'b1;
    end

     
end
endmodule