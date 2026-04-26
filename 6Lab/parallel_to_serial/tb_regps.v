`timescale 1ns/100ps
    module tb_regps();

    logic clk,reset;

    logic [3:0] dat;
    logic [1:0] iter;
    logic s_out_test, load;

    logic [4:0] vectornum, errors;
    logic [3:0] testvectors [4:0];

    regps regps_inst(.S_out(s_out_test), .clk(clk), .Data(dat), .Load(load));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_regps);

        $readmemb ("testcase.txt", testvectors);
        vectornum =0;
        errors=0;
        iter = 3;

        reset =1; #27; reset=0;
    end

    always @ (posedge clk)
    begin
    
    if(!reset)
    begin
        #1;
        if (s_out_test!==dat[iter])
            begin
                $display("Error: inputs = %b", dat);
                $display(" outputs = %b (%b expected)", s_out_test,
                dat[iter]);
                errors = errors+1;
            end

            
            if(iter === 0) begin
                iter = 3;
                vectornum = vectornum+1;
            end else begin
                iter = iter -1;
            end
            
            
            if (testvectors[vectornum]===4'bx)
            begin
                $display("%d tests completed with %d errors",
                vectornum, errors);
                $finish;
            end
    end
    end

    always @(negedge clk)
    begin
        
        if (iter === 3) begin
            dat = testvectors [vectornum];
            load = 1;
        end
        else begin
            load = 0;
        end
    end
    
endmodule