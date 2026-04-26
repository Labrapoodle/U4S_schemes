module flopen(
    input logic clk,    
    input logic en,
    input logic d,
    output logic q
);
// synchronous reset

always_ff @(posedge clk)
    begin
        if (en) q <= d;
    end
endmodule