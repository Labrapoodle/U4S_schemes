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

    assign c = (q == 20'hFFFFF);

endmodule

module counter (input logic clk,
        input logic button,
        input logic reset,
        output logic [3:0] q,
        output logic ol);

    logic out;

    antitinkling nan_tklng(.button(button), .clk(clk), .reset(reset), .);

    always_ff @(posedge clk)
    begin
        if (reset) q <= 0;
        else q <= q + out;        
    end

    assign ol = (q==4'b1111);
endmodule