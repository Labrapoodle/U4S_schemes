`timescale 1ns/100ps
    module tb_distributor();

    logic clk,reset;
       
    logic [3:0] Q;

    

    

    distributor dbr_inst(.Q(Q) ,  .clk(clk), .reset(reset));
    
    always begin
        clk=1; #5; clk=0; #5;
    end

    initial
    begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_distributor);

        //$readmemb ("testcase.txt", testvectors);
        
        
        
        reset =1; #27; reset=0;
        #200;
        $display("Конец");
        $finish;
    end

    

    
    
endmodule