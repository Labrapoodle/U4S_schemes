module counter (input logic clk,
        input logic button,
        input logic reset,
        output logic [3:0] q,
        output logic ol);

    logic out;

    antitinkling nan_tklng(.button(button), .clk(clk), .reset(reset), .out(out));

    always_ff @(posedge out or posedge reset)
    begin
        if (reset) q <= 0;
        else q <= q + 1;        
    end

    assign ol = (q==4'b1111);
endmodule