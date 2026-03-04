`timescale 1ns/100ps

module full_tb;  

    
    logic A, B, C_IN;
    logic SUM, C_OUT;  

    
    full_sum dut (    
        .SUM(SUM),
        .C_OUT(C_OUT),
        .A(A),      
        .B(B),
        .C_IN(C_IN)
    );

    
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, full_tb);
        // Начальные значения
        A = 0;
        B = 0;
        C_IN = 0;
        #10;
        
        A = 0;
        B = 0;
        C_IN = 1;
        #10;

        A = 0;
        B = 1;
        C_IN = 0;
        #10;

        A = 0;
        B = 1;
        C_IN = 1;
        #10;

        A = 1;
        B = 0;
        C_IN = 0;
        #10;

        A = 1;
        B = 0;
        C_IN = 1;
        #10;

        A = 1;
        B = 1;
        C_IN = 0;
        #10;

        A = 1;
        B = 1;
        C_IN = 1;
        #10;

        $finish;  
    end

    

endmodule