`timescale 1ns/100ps
    module tb_flopr();

    logic clk,reset;

    
    logic  a ,y, yexpected, y_exp_prev;

    logic [31:0] vectornum, errors;
    logic [1:0] testvectors [3:0];

    

    flopr flopr_inst(.q(y) , .d(a), .clk(clk), .reset(reset));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_flopr);

        //$readmemb ("testcase.txt", testvectors);
        testvectors[0] = 2'b00; 
        testvectors[1] = 2'b11;
        testvectors[2] = 2'b00; 
        testvectors[3] = 2'bxx;
        vectornum =0;
        errors=0;
        y_exp_prev = 0; 
        yexpected = 0;
        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
        if(reset)
        begin
            a <= 1'b0;
            yexpected <= 1'b0;
            y_exp_prev <= 1'b0;
        end
        y_exp_prev <= yexpected;
        {a, yexpected} <= testvectors [vectornum];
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
            
            if (testvectors[vectornum]===2'bx)
            begin
                $display("%d tests completed with %d errors",
                vectornum, errors);
                $stop;
            end
        end
    end
    
endmodule