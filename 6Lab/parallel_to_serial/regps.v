module regps(
    output logic S_out,
    input logic Load,
    input logic clk,
    input logic [3:0] Data
);

logic [3:0] q_internal;

always_ff @(posedge clk)
begin
    if (Load) begin
        q_internal <= Data;
    end else
    begin
        q_internal <= {q_internal[2:0],1'b0};
    end
end

assign S_out = q_internal[3];

endmodule