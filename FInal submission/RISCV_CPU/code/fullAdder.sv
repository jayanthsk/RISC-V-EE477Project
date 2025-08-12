`timescale 1ps/1ps

// This file implements a full adder. It takes inputs A, B, and cin. It sums A and B 
// while taking into account the carry in signal. It outputs the computed sum of A and B
// and outputs the carryout signal as well. 

module fullAdder (A, B, cin, sum, cout);

	input logic A, B, cin;
	output logic sum, cout;
	
	logic andTemp1, andTemp2, andTemp3;
	
	// Find the sum
	xor #50 xor1 (sum, A, B, cin);
	
	// Find the carryout
	and #50 and1 (andTemp1, A, B);
	and #50 and2 (andTemp2, A, cin);
	and #50 and3 (andTemp3, B, cin);
	or  #50 or1  (cout, andTemp1, andTemp2, andTemp3);
	
endmodule

module fullAdder_testbench();

	logic A, B, cin, sum, cout;
	
	fullAdder dut (.A, .B, .cin, .sum, .cout);
	integer i;
	initial begin
		// Test all combinations
		for(i = 0; i < 2**3; i++) begin
			{A, B, cin} = i; #150;
		end
 	end

endmodule
	
//this module is also an implementation of the adder in 32 bits
//no carryout will be outputted
module Adder (A, B, sum);
//handling inputs and outputs
	input logic [31:0] A, B;
	output logic [31:0] sum;
	
	//array of couts
	logic [32:0] carries;
	
	//handling no carryin on the first bit
	assign carries[0] = 1'b0;
	
	//handling generation of 32 one bit adders
	genvar i;
	generate
		for(i=0; i<32; i++) begin: addModule
			fullAdder oneAdder (.A(A[i]), .B(B[i]), .cin(carries[i]), .cout(carries[i+1]), .sum(sum[i]));
		end
	
	endgenerate

endmodule
