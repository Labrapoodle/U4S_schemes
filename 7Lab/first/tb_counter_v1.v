`timescale 1ns/100ps
module tb_counter();

    
    logic        clk, reset, button;
    logic [3:0]  q;
    logic        ol;

    
    logic [4:0] vectornum, errors;
    logic [4:0] testvectors[19:0];   

    
    counter counter_inst (
        .clk    (clk),
        .button (button),
        .reset  (reset),
        .q      (q),
        .ol     (ol)
    );

    
    always begin
        clk = 1; #5; clk = 0; #5;
    end

    
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_counter);
        $readmemb("testcase.txt", testvectors);
        vectornum = 0;
        errors    = 0;
        button    = 0;

        
        
        force counter_inst.out = 1'b0;

        reset = 1; #27; reset = 0;
    end

    
    always @(negedge clk) begin
        if (!reset) begin
            button = testvectors[vectornum][4];   
            if (testvectors[vectornum][4])
                force counter_inst.out = 1'b1;    
            
        end
    end

    
    always @(posedge clk) begin
        if (!reset) begin
            force counter_inst.out = 1'b0;
            #1;   

            if (testvectors[vectornum] !== 5'bxxxxx) begin

                
                if (q !== testvectors[vectornum][3:0]) begin
                    $display("Error: inputs  = button=%b",
                              testvectors[vectornum][4]);
                    $display("       outputs = q=%b (%b expected)",
                              q, testvectors[vectornum][3:0]);
                    errors = errors + 1;
                end

                
                if (ol !== (q == 4'b1111)) begin
                    $display("Error: ol=%b (q=%b, expected ol=%b)",
                              ol, q, (q == 4'b1111));
                    errors = errors + 1;
                end

                vectornum = vectornum + 1;

            end else begin
                $display("%0d tests completed with %0d errors",
                          vectornum, errors);
                $finish;
            end
        end
    end

endmodule
