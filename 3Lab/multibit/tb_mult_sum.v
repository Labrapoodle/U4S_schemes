`timescale 1ns/100ps

module mult_tb;  

    
    logic [3:0] a;
    logic [3:0] b;
    logic c_in;
    logic [3:0] sum;
    logic c_out;  

    
    mult_sum dut (    
        .SUM(sum),
        .C_OUT(c_out),
        .A(a),      
        .B(b),
        .C_IN(c_in)
    );

    
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, mult_tb);
        // Тест 1: 8+ 7
        a = 4'd8;
        b = 4'd7;
        c_in = 0;
        #10;
        $display("Results: %d + %d = %d (C_OUT = %b)", a, b, sum, c_out);
        
        a = 4;
        b = 7;
        c_in = 0;
        #10;
        $display("Results: %d + %d = %d (C_OUT = %b)", a, b, sum, c_out);
        
        a = 8;
        b = 8;
        c_in = 0;
        #10;
        $display("Results: %d + %d = %d (C_OUT = %b)", a, b, sum, c_out);
        
        a = 16;
        b = 16;
        c_in = 0;
        #10;
        $display("Results: %d + %d = %d (C_OUT = %b)", a, b, sum, c_out);
        

        $finish;  
    end

    

endmodule