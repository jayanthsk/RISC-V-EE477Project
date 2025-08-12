`timescale 1ps/1ps

// This file implements one slice of an ALU. It takes in inputs A, B, cin, and cntrl 
// and computes the required computation based on the cntrl signal. It outputs the result
// as well as the carry out signal.

module alu_slice(A, B, cin, cout, cntrl, result);
	
	input logic A, B, cin;
	input logic	[2:0]	cntrl;
	output logic cout, result;
	
	logic sum;
	logic [7:0] muxIn;
	
	// cntrl			Operation						Notes:
	// 000:			result = B						value of overflow and carry_out unimportant
	// 010:			result = A + B
	// 011:			result = A - B
	// 100:			result = bitwise A & B		value of overflow and carry_out unimportant
	// 101:			result = bitwise A | B		value of overflow and carry_out unimportant
	// 110:			result = bitwise A XOR B	value of overflow and carry_out unimportant
	assign muxIn[0] = B;
	assign muxIn[2] = sum;
	assign muxIn[3] = sum;
	and #50 and1 (muxIn[4], A, B);
	or  #50 or1  (muxIn[5], A, B);
	xor #50 xor1 (muxIn[6], A, B);
	
	// uses the adder/subtractor to compute based on the cntrl signal
	adder_subtractor add_sub(.A, .B, .subtract(cntrl[0]), .cin, .cout, .sum);
	
	// Mux to choose the output depending on control
	mux8_1 mux81(.in(muxIn), .sel(cntrl), .en(1'b1), .out(result));
	
endmodule

module alu_slice_testbench();
	
	logic A, B, cin;
	logic	[2:0]	cntrl;
	logic cout, result;

	alu_slice dut(.A, .B, .cin, .cout, .cntrl, .result);
	
	initial begin
		// initialize inputs
		A = 1'b0; B = 1'b0; cin = 1'b0; cntrl = 3'b0; #400;
		// test pass
		B = 1'b1; #400;
		// test add 0 + 1
		cntrl = 3'b010; #400;
		// test add 1 + 1
		A = 1'b1; #400;
		// test add 1 + 1 with cin
		cin = 1'b1; #400;
		// test subtract 1 - 1;
		cin = 1'b0; cntrl = 3'b011; #400;
		// test subtract 0 - 1;
		A = 1'b0; #400;
		// test subtract 0 - 1 with cin;
		cin = 1'b1; #400;
		// test AND 0,1
		cntrl = 3'b100; #400;
		// test AND 1,1
		A = 1'b1; #400;
		// test OR 1,1
		cntrl = 3'b101; #400;
		// test OR 0,1
		A = 1'b0; #400;
		// test OR 0,0
		B = 1'b0; #400;
		// test XOR 0,0
		cntrl = 3'b110; #400;
		// test XOR 1,0
		A = 1'b1; #400;
		// test XOR 1,1
		B = 1'b1; #400;
	end

endmodule

