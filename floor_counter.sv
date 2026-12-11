`timescale 1ns / 1ps

module floor_counter(
      input logic clock,reset,
      input logic sus,jos,
      output logic [2:0] etaj_curent
    );

always_ff @(posedge clock,posedge reset) begin
    if(reset == 1)
        etaj_curent <= 0;
    else begin 
        if(sus==1) begin
        etaj_curent <= etaj_curent + 1; 
        end
        if(jos==1) begin 
         etaj_curent <= etaj_curent - 1; 
        end
    end 
end

endmodule

