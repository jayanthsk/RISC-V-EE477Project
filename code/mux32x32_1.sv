`timescale 1ps/1ps

// This file implements a 32x32:1 multiplexor using 64 32:1 multiplexors. 

module mux32x32_1(in, sel, out);
	input logic [31:0][31:0] in;
	input logic [4:0] sel;
	output logic [31:0] out;
	logic [31:0][31:0] muxInput;
	int j, k;
	
	// flips data points in the 2D array
	always_comb begin 
		for(j = 0; j < 32; j++) begin
			for(k = 0; k < 32; k++) begin
				muxInput[j][k] = in[k][j];
			end
		end
	end
	
	genvar i;
	generate 
	 for(i = 0; i < 32; i++) begin : eachMux
		mux32_1 mux_32_1 (.in(muxInput[i]) , .sel, .out(out[i])); 
	 end 
	endgenerate 
endmodule

module mux32x32_1_testbench();
	logic [31:0][31:0] in;
	logic [4:0] sel;
	logic [31:0] out;
	
	mux32x32_1 dut (.in, .sel, .out);
	
	int i;
	
	initial begin
		// initialize input values
		for(int i = 0; i < 32; i++) begin
			in[i] = i;
		end
		sel = 5'd0; #500;
		
		// read every input to make sure it works
		for(int i = 0; i < 32; i++) begin
			sel = i; #500;
		end
	end
endmodule
