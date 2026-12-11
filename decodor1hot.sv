`timescale 1ns / 1ps

module decodor1hot				 
	(
		input logic [2:0] in,
  		output logic [7:0] out
    );
		assign out = 1 << in; 
	// prin shiftare
	// 1<<0 == 1 == 4'b0001; 
	// 1<<1 == 2 == 4'b0010; 
	// 1<<2 == 4 == 4'b0100; 
	// 1<<3 == 8 == 4'b1000; 
 
    
endmodule
