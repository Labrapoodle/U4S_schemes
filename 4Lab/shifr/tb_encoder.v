`timescale 1ns/100ps
    module tb_encoder();

    logic clk,reset;

    logic [3:0] a;
    logic [1:0] y, yexpected;

    logic [31:0] vectornum, errors;
    logic [5:0] testvectors [100:0];

    encoder encoder_inst(.pezultat(y) , .dannble(a));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_encoder);

        $readmemb ("testcase.txt", testvectors);
        vectornum =0;
        errors=0;
        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
        #1; {a, yexpected} = testvectors [vectornum];
    end

    always @(negedge clk)
    begin
        if (~reset)
        begin
            if (y!==yexpected)
            begin
                $display("Error: inputs = %b", a);
                $display(" outputs = %b (%b expected)", y,
                yexpected);
                errors = errors+1;
            end

            vectornum = vectornum+1;
            
            if (testvectors[vectornum]===6'bx)
            begin
                $display("%d tests completed with %d errors",
                vectornum, errors);
                $stop;
            end
        end
    end
    $finish
endmodule