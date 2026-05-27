module antitinkling (
        input logic button,
        input logic clk,
        input logic reset,
        output logic out
        );
    logic c;
    logic [19:0] q;
    
    always_ff @(posedge c)
    begin
        out <= button;
    end
        
    always_ff @(posedge clk, posedge reset)
    begin
        if (reset) q <= 0;
        else q <= q + 1;
    end

    assign c = (q == 4'hF);

endmodule