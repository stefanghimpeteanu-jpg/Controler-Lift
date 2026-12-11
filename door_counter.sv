`timescale 1ns / 1ps

module door_counter(
     input logic clock,reset,en,
     output logic [1:0] out
    );
    always_ff @(posedge clock,posedge reset) begin
    if(reset == 1)
       out <= 0;
    else begin 
        if(en==1) begin
        out <= out + 1; 
        end
        if(en==0) begin 
        out <= 0; 
        end
    end 
end
endmodule
