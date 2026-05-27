`timescale 1ns/100ps

module tb_counter_v2();

    logic clk;
    logic button;
    logic reset;
    logic [3:0] q_test;
    logic ol_test;

    logic [4:0] vectornum, errors;
    logic [3:0] testvectors [16:0]; // Массив для 17 строк (0..15 + xxxx)
    
    int clk_counter;

    counter_v2 counter_inst (
        .clk(clk),
        .button(button),
        .reset(reset),
        .q(q_test),
        .ol(ol_test)
    );
    
    always begin
        clk = 1; #5; clk = 0; #5;
    end

    // Блок инициализации
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, tb_counter_v2);

        \
        $readmemb("testcase.txt", testvectors);
        
        vectornum = 0;
        errors = 0;
        button = 0;
        clk_counter = 0;

        
        reset = 1; 
        #15; 
        reset = 0;
    end

    
    always @(negedge clk) begin
        if (reset) begin
            button      <= 0;
            clk_counter <= 0;
        end else begin
            clk_counter <= clk_counter + 1;
            
            
            if (clk_counter == 20) begin
                button <= 1; // Нажали (сигнал пошел в antitinkling) 
            end 
            
            else if (clk_counter == 30) begin
                button <= 0; // Отпустили
                clk_counter <= 0; 
            end
        end
    end

    
    always @(q_test) begin
        
        #1; 
        
        if (!reset) begin
            
            if (q_test !== testvectors[vectornum]) begin
                $display("Error at vector %d: outputs = %b (%b expected)", 
                         vectornum, q_test, testvectors[vectornum]);
                errors = errors + 1;
            end else begin
                $display("Vector %d passed: q = %b", vectornum, q_test);
            end

            
            vectornum = vectornum + 1;

            
            if (testvectors[vectornum] === 4'bx || vectornum == 16) begin
                $display("%d tests completed with %d errors", vectornum, errors);
                $finish;
            end
        end
    end
    
endmodule