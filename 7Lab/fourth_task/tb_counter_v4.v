`timescale 1ns/100ps
module tb_counter_v4();

    logic       clk, reset;
    logic [8:0] q;
    logic       ol;

    counter_v4 dut (
        .clk(clk), .reset(reset),
        .q(q), .ol(ol)
    );

    always begin
        clk = 1; #5;
        clk = 0; #5;
    end

    initial begin
        $dumpfile("waveform_v4.vcd");
        $dumpvars(0, tb_counter_v4);

        reset = 1; #27; reset = 0;
        @(posedge clk); #1;

        $display("After reset: q = %0d, ol = %b", q, ol);

        repeat(260) begin
            @(posedge clk); #1;
            $display("q = %0d, ol = %b", q, ol);
        end

        $finish;
    end

endmodule
