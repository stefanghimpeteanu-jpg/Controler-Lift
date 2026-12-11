`timescale 1ns / 1ps

module testbench();
       logic clk_100MHz, reset;
       logic [2:0] etaj_cerut;
       logic [7:0] out;
       
       top top_dut(.*);
       
      initial #300 $stop();
      
      initial begin
        clk_100MHz=0;
        forever #2.5 clk_100MHz=~clk_100MHz;
      end
      
      initial begin
        #5 reset=1;
        #5 reset=0;
      end
      
      initial begin
        #10 etaj_cerut=6;
        #140 etaj_cerut=4;
      end
endmodule
