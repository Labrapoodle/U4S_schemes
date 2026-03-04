`timescale 1ns/100ps

module half_tb;  

   
    logic KEY0, KEY1;
    logic SUM, C_out;  

    // Инстанцирование полусумматора
    // Формат: <имя_модуля> <имя_экземпляра> ( .порт(сигнал), .порт(сигнал) );
    L3_half uut (    
        .SUM(SUM),
        .C_out(C_out),
        .A(KEY0),     
        .B(KEY1)
    );

    // Процесс генерации тестовых сигналов
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, half_tb);
        
        KEY0 = 0;
        KEY1 = 1;
        #10;
        
        KEY0 = 1;
        KEY1 = 0;
        #10;
        
        KEY0 = 0;
        KEY1 = 1;
        #10;
        
        KEY0 = 1;
        KEY1 = 1;
        #10;
        
        $finish;  
    end

    
    initial begin
        $monitor("Time = %t, KEY0=%b, KEY1=%b, SUM=%b, C_out=%b", 
                  $time, KEY0, KEY1, SUM, C_out);
    end

endmodule