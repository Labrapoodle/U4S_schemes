`timescale 1ns/100ps
    module tb_flopen();

    logic clk,reset;

    
    logic  a ,y, en, yexpected, y_exp_prev;

    logic [31:0] vectornum, errors;
    logic [2:0] testvectors [7:0];

    

    flopen flopen_inst(.q(y) , .d(a), .clk(clk), .en(en));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_flopen);

        $readmemb ("testcase.txt", testvectors);
        
        a = 0;
        en = 0;
        vectornum =0;
        errors=0;
        y_exp_prev = 0; 
        yexpected = 0;
        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
        
        y_exp_prev <= yexpected;
        {en, a, yexpected} <= testvectors [vectornum];
    end

    always @(negedge clk)
    begin
        
        if (~reset)
        begin
            if (y!==y_exp_prev)
            begin
                $display("Error: inputs = %b", a);
                $display(" outputs = %b (%b expected)", y,
                yexpected);
                errors = errors+1;
            end

            vectornum = vectornum+1;
            
            if (testvectors[vectornum]===3'bx)
            begin
                $display("%d tests completed with %d errors",
                vectornum, errors);
                $stop;
            end
        end
    end
    
endmodule