`timescale 1ns/100ps
    module tb_mux_8_4();

    logic clk,reset;

    logic  [1:0] selector;
    logic [7:0] y, yexpected, in_3, in_2, in_1, in_0;

    logic [4:0] vectornum, errors;
    logic [41:0] testvectors [5:0];

    mux_8_4 mux_inst(.OUT(y) , .IN_3(in_3), .IN_2(in_2), .IN_1(in_1), .IN_0(in_0), .sel(selector));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_mux_8_4);

        $readmemb ("testcase.txt", testvectors);
        vectornum =0;
        errors=0;
        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
        #1; {in_3, in_2, in_1, in_0, selector, yexpected} = testvectors [vectornum];
    end

    always @(negedge clk)
    begin
        if (~reset)
        begin
            if (y!==yexpected)
            begin
                $display("Error: inputs = %b", selector);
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