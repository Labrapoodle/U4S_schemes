`timescale 1ns/100ps
    module tb_mux();

    logic clk,reset;

    logic [1:0] a;
    logic  y, yexpected, selector;

    logic [4:0] vectornum, errors;
    logic [3:0] testvectors [5:0];

    mux mux_inst(.out(y) , .data(a), .control(selector));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_mux);

        $readmemb ("testcase.txt", testvectors);
        vectornum =0;
        errors=0;
        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
        #1; {a,selector, yexpected} = testvectors [vectornum];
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
            
            if (testvectors[vectornum]===4'bx)
            begin
                $display("%d tests completed with %d errors",
                vectornum, errors);
                $stop;
            end
        end
    end
    
endmodule