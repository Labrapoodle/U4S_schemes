`timescale 1ns/100ps
    module tb_alu();

    logic clk,reset;

    logic [2:0] control;
    logic  [3:0] A, B, y, yexpected;

    logic [8:0] vectornum, errors;
    logic [14:0] testvectors [8:0];

    alu alu_inst(.operandA(A) , .operandB(B), .funcsel(control), .result(y));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_alu);

        $readmemb ("testcase.txt", testvectors);
        vectornum =0;
        errors=0;
        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
        #1; {A,B,control, yexpected} = testvectors [vectornum];
    end

    always @(negedge clk)
    begin
        if (~reset)
        begin
            if (y!==yexpected)
            begin
                $display("Error: inputs A=%b B=%b control=%b", A, B, control);
                $display(" outputs = %b (%b expected)", y,
                yexpected);
                errors = errors+1;
            end

            vectornum = vectornum+1;
            
            if (testvectors[vectornum]==={15{1'bx}})
            begin
                $display("%d tests completed with %d errors",
                vectornum, errors);
                $stop;
            end
        end
    end
    
endmodule