`timescale 1ps/1ps

// Register module with write enable made up of DFFs
// Parameters - Width: Register width in bits
module register #(parameter WIDTH=32) (in, out, writeEnable, reset, clk);
	
	output logic [WIDTH - 1:0] out;
	input logic [WIDTH - 1:0] in;
	input logic writeEnable, reset, clk;

	// Width must be greater than 0 bits
	initial assert(WIDTH>0); 

	// Generate DFFs
	genvar i; 
	generate 
		for(i = 0; i < WIDTH; i++) begin : eachDff 
			enableDFF enDFF (.q(out[i]),  .d(in[i]),  .en(writeEnable), .reset, .clk); 
		end 
	endgenerate
	
endmodule 
