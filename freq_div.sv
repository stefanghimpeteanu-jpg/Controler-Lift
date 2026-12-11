`timescale 1ns / 1ps

module freq_div(
      input logic clk_100MHz,reset,
      output logic clk_2Hz
    );
    
    logic [31:0] counter, factor=(100000000)/(2*2);
    
    always_ff @(posedge clk_100MHz, posedge reset) begin
      if(reset==1) begin
         clk_2Hz<=0;
         counter<=0;
      end
    else begin
       if(counter==factor-1) begin
          clk_2Hz<=~clk_2Hz;
         counter<=0;
       end
       else begin
       counter<=counter+1;
       end
     end
    end
endmodule
