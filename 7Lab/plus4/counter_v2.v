// Модуль антидребезга (Листинг 1 из методички)
module antitinkling (
    input  logic button,
    input  logic clk,
    input  logic reset,
    output logic out
);
    logic c;
    logic [19:0] q; // для симуляции 3:0 и константа 4'hF
    
    always_ff @(posedge c) begin
        out <= button;
    end
        
    always_ff @(posedge clk or posedge reset) begin
        if (reset) q <= 0;
        else       q <= q + 1;
    end

    assign c = (q == 20'hFFFFF); 

endmodule


module counter_v2 (
    input  logic clk,
    input  logic button,
    input  logic reset,
    output logic [3:0] q,
    output logic ol
);

    logic out;
    logic out_reg;
    logic btn_pressed;

    
    antitinkling nan_tklng (
        .button(button), 
        .clk(clk), 
        .reset(reset), 
        .out(out)
    );

    
    always_ff @(posedge clk or posedge reset) begin
        if (reset) out_reg <= 1'b0;
        else       out_reg <= out;
    end
    
    
    assign btn_pressed = out && !out_reg;

    
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            q <= 4'b0000;
        end else if (btn_pressed) begin
            q <= q + 4'd4; // Шаг +4
        end
    end

    
    assign ol = (q == 4'd12);

endmodule