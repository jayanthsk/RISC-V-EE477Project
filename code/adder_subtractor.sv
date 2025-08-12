`timescale 1ps/1ps

// This file implements an adder subtractor capable of adding and subtracting.
// It uses a 2:1 mux as well as a full adder to complete its computation.

module adder_subtractor(A, B, subtract, cin, cout, sum);
	
	input logic A, B, subtract, cin;
	output logic sum, cout;
	logic NB;
	logic muxOut;
	
	not #50 not1 (NB, B);
	
	// mux to choose between B or inverted B depending on subtract
	mux2_1 mux21(.out(muxOut), .i0(B), .i1(NB), .sel(subtract));
	
	// a full adder for computation
	fullAdder adder(.A, .B(muxOut), .cin, .sum, .cout);
	
endmodule

module adder_subtractor_testbench();
	
	logic A, B, subtract, cin;
	logic sum, cout;

	adder_subtractor dut (.A, .B, .subtract, .cin, .cout, .sum);
	
	integer i;
	initial begin
		subtract = 1'b0; #50;
		// Test all combinations for adding
		for(i = 0; i < 2**3; i++) begin
			{A, B, cin} = i; #300;
		end
		subtract = 1'b1; #50;
		// Test all combinations for subtracting
		for(i = 0; i < 2**3; i++) begin
			{A, B, cin} = i; #300;
		end
 	end

endmodule



