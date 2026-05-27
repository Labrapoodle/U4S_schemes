module antitinkling (
    input  logic button,
    input  logic clk,
    input  logic reset,
    output logic out
);
    logic c;
    logic [19:0] q; 
    
    always_ff @(posedge c) begin
        out <= button;
    end
        
    always_ff @(posedge clk or posedge reset) begin
        if (reset) q <= 0;
        else       q <= q + 1;
    end

    assign c = (q == 20'hFFFFF); 

endmodule



module counter (
    input  logic clk,
    input  logic button,
    input  logic reset,
    input  logic load,                 
    input  logic [3:0] data_load,       
    output logic [3:0] q,
    output logic ol
);

    logic out;

    antitinkling nan_tklng (
        .button(button), 
        .clk(clk), 
        .reset(reset), 
        .out(out)
    );

    always_ff @(posedge out or posedge reset) begin
        if (reset) begin
            q <= 4'b0000;              
        end else if (load) begin
            q <= data_load;            
        end else begin
            q <= q + 1'b1;             
        end
    end

    assign ol = (q == 4'b1111);

endmodule