`timescale 1ns/100ps

module tb_counter_v3();

    logic clk, reset, button, load;
    logic [3:0] data_load;
    logic [3:0] q;
    logic ol;

    logic [4:0] vectornum, errors;
    logic [9:0] testvectors[19:0]; 

    counter counter_inst (
        .clk       (clk),
        .button    (button),
        .reset     (reset),
        .load      (load),
        .data_load (data_load),
        .q         (q),
        .ol        (ol)
    );

    always begin
        clk = 1; #5; clk = 0; #5;
    end

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_counter_v3);
        
        $readmemb("testcase.txt", testvectors);
        
        vectornum = 0;
        errors    = 0;
        button    = 0;
        load      = 0;
        data_load = 4'b0000;

        force counter_inst.out = 1'b0;

        // Асинхронный сброс схемы в начале
        reset = 1; #27; reset = 0;
    end

    always @(negedge clk) begin
        if (!reset) begin
            button    = testvectors[vectornum][9]; 
            load      = testvectors[vectornum][8]; 
            data_load = testvectors[vectornum][7:4]; 
            
            if (testvectors[vectornum][9]) begin
                force counter_inst.out = 1'b1;
            end
        end
    end

    always @(posedge clk) begin
        if (!reset) begin
            force counter_inst.out = 1'b0;
            
            #1; 

            
            if (testvectors[vectornum] !== 10'bxxxxxxxxxx) begin
                
                if (q !== testvectors[vectornum][3:0]) begin
                    $display("Error at vector %0d: inputs: button=%b load=%b data=%b", 
                             vectornum, testvectors[vectornum][9], testvectors[vectornum][8], testvectors[vectornum][7:4]);
                    $display("                 outputs: q=%b (%b expected)", q, testvectors[vectornum][3:0]);
                    errors = errors + 1;
                end else begin
                    $display("Vector %0d passed: button=%b load=%b data_load=%b -> q=%b (ol=%b)", 
                             vectornum, button, load, data_load, q, ol);
                end

                
                if (ol !== (q == 4'b1111)) begin
                    $display("Error: ol=%b (expected %b)", ol, (q == 4'b1111));
                    errors = errors + 1;
                end

                vectornum = vectornum + 1;

            end else begin
                
                $display("%0d tests completed with %0d errors", vectornum, errors);
                $finish;
            end
        end
    end

endmodule