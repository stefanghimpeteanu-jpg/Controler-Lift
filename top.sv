`timescale 1ns / 1ps

module top(
       input logic clk_100MHz, reset,
       input logic [2:0] etaj_cerut,
       output logic [7:0] out
    );
    
    logic w0,w1,w2,w4;
    logic [2:0] w3;
    logic [1:0] w5;
    
    freq_div f(
       .clk_100MHz(clk_100MHz),
       .reset(reset),
       .clk_2Hz(w0)
    );
    
    floor_counter f1(
       .clock(clk_100MHz),
       .reset(reset),
       .sus(w1),
       .jos(w2),
       .etaj_curent(w3)
    ); 
    
    fsm fs(
       .clock(clk_100MHz),
       .reset(reset),
       .etaj_cerut(etaj_cerut),
       .sus(w1),
       .jos(w2),
       .etaj_curent(w3),
       .door_cnt_en(w4),
       .door_cnt_val(w5)
    );
    
    door_counter d1(
       .clock(clk_100MHz),
       .reset(reset),
       .en(w4),
       .out(w5)
    ); 
    
    decodor1hot d2(
        .in(w3),
        .out(out)
    
    );
endmodule
