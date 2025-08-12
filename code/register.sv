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

// Testbench for register
module register_testbench();

	logic [63:0] out;
	logic [63:0] in;
	logic writeEnable, reset, clk;

	register dut (.in, .out, .writeEnable, .reset, .clk);

	// Set up the clock.
	parameter CLOCK_PERIOD=100;
	initial begin
		clk <= 0;
		forever #(CLOCK_PERIOD/2) clk <= ~clk;
	end

	initial begin
		// Set initial values
		in = 64'd15; writeEnable = 0; reset = 1; #50;
		// Ensure register is not written to when not enabled
		reset = 0; #500;
		// Test writing 15 to register
		writeEnable = 1; #200;
		// Test writing 14 to register
		in = 64'd14; #200
		writeEnable = 0; #200;
	end
	
endmodule 