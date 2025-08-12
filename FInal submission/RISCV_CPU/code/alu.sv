`timescale 1ps/1ps

// This file implements the functionality of an alu that is capable of 8 different operations.
// The operations include pass, adding, subtracting, shifting, as well as bitwise and, or, and xor.

// Inputs A, B are 32 bit data inputs

// Meaning of signals in and out of the ALU:
// Flags:
// negative: whether the result output is negative if interpreted as 2's comp.
// zero: whether the result output was a 32-bit zero.
// overflow: on an add or subtract, whether the computation overflowed if the inputs are interpreted as 2's comp.
// carry_out: on an add or subtract, whether the computation produced a carry-out.

// cntrl			Operation						Notes:
// 000:			result = B						value of overflow and carry_out unimportant
// 001:			result = left shift
// 111:			result = right shift
// 010:			result = A + B
// 011:			result = A - B
// 100:			result = bitwise A & B		value of overflow and carry_out unimportant
// 101:			result = bitwise A | B		value of overflow and carry_out unimportant
// 110:			result = bitwise A XOR B	value of overflow and carry_out unimportant

// ALUOUT
// 00: ALU result out
// 01: SLT result out(for SLTI and SLT instructions)
// 10: Shift operations result out
// 11: 0

// Logical
// 1: When doing a shift operation, do a logical shift
// 0: when doing a shift operation, do a arithmetic shift

module alu(A, B, cntrl, ALUOut, Logical, result, negative, zero, overflow, carry_out);
   
	input logic		[31:0]	A, B;  // 32 data input A, B
	input logic		[2:0]		cntrl; // ALU control
	input logic					Logical; // Logical shift if 1, arithmetic otherwise
	input logic		[1:0]		ALUOut;  // Choose output for execute stage
	output logic	[31:0]	result;
	output logic				negative, zero, overflow, carry_out;  // flags
	
	logic [7:0] zero_8;
	logic [1:0] zero_2;
	logic [31:0] slice_cout;
	logic [31:0] sltResult, shiftedResult;
	logic [31:0] ALU_result;
	logic [4:0] shamt;
	
	assign shamt = B[4:0];
	
	// ALU Shifter
	shifter shift(.value(A), .direction(cntrl[1]), .distance(shamt), .logical(Logical), .result(shiftedResult));
	
	
	// seperate module for 1st slice due to subtract carry in
	alu_slice slice_1 (.A(A[0]), .B(B[0]), .cin(cntrl[0]), .cout(slice_cout[0]), .cntrl, .result(ALU_result[0]));	
	
	genvar i;
	generate 
	 for(i = 1; i < 32; i++) begin : eachRegister 
		alu_slice slice(.A(A[i]), .B(B[i]), .cin(slice_cout[i-1]), .cout(slice_cout[i]), .cntrl, .result(ALU_result[i]));
	 end 
	endgenerate
	
	// check carry in and carry out of last slice for overflow
	xor #50 xor1(overflow, slice_cout[31], slice_cout[30]);
	
	// check most significant bit for sign
	assign negative = ALU_result[31];
	
	// set carry_out to the last slice cout
	assign carry_out = slice_cout[31];
	
	// zero flag
	// nor for every 4 slices
	generate 
	 for(i = 0; i < 8; i++) begin : eachNor
		nor #50 nor1(zero_8[i], ALU_result[i * 4], ALU_result[i * 4 + 1], ALU_result[i * 4 + 2], ALU_result[i * 4 + 3]);
	 end 
	endgenerate
	
	// and gate to see if every 4 nor's had 1 as output
	generate 
	 for(i = 0; i < 2; i++) begin : eachAnd
		and #50 and1(zero_2[i], zero_8[i * 4], zero_8[i * 4 + 1], zero_8[i * 4 + 2], zero_8[i * 4 + 3]);
	 end 
	endgenerate
	
	// output zero signal
	and #50 and2(zero, zero_2[0], zero_2[1]);
	
	// zero extend neg to get stl_result
	zeroExtend #(.WIDTH(1)) neg_extend (.in(negative), .out(sltResult));
	
	mux4_1 #(.WIDTH(32)) STLI_mux (.out(result), .i0(ALU_result), .i1(sltResult), .i2(shiftedResult), .i3(32'd0), .sel(ALUOut));
	
endmodule

// Testbench for ALU
module alustim();
	
	parameter delay = 10000;

	logic		[31:0]	A, B;  // 32 data input A, B
	logic		[2:0]		cntrl; // ALU control
	logic					Logical; // Logical shift if 1, arithmetic otherwise
	logic		[1:0]		ALUOut;  // Choose output for execute stage
	logic		[31:0]	result;
	logic					negative, zero, overflow, carry_out;  // flags

	parameter ALU_PASS_B=3'b000, ALU_LS=3'b001, ALU_ADD=3'b010, ALU_SUBTRACT=3'b011, ALU_AND=3'b100, ALU_OR=3'b101, ALU_XOR=3'b110, ALU_RS=3'b111;
	
	alu dut (.A, .B, .cntrl, .ALUOut, .Logical, .result, .negative, .zero, .overflow, .carry_out);

	// Force %t's to print in a nice format.
	initial $timeformat(-9, 2, " ns", 10);

	integer i;
	logic [63:0] test_val;
	initial begin
		Logical = 1;
		ALUOut = 0;
		$display("%t testing PASS_B operations", $time);
		cntrl = ALU_PASS_B;
		for (i=0; i<10; i++) begin
			A = $random(); B = $random();
			#(delay);
			assert(result == B && negative == B[31] && zero == (B == 32'd0));
		end
		
		$display("%t testing addition", $time);

		cntrl = ALU_ADD;
		// Test add
		A = 32'h00000001; B = 32'h00000001;
		#(delay);
		assert(result == 32'h00000002 && carry_out == 0 && overflow == 0 && negative == 0 && zero == 0);
		
		A = 32'h00000001; B = 32'hFFFFFFF8;
		#(delay);
		assert(result == 32'hFFFFFFF9 && carry_out == 0 && overflow == 0 && negative == 1 && zero == 0);
		
		A = 32'h0F0F0F0F; B = 32'h00F0F0F0;
		#(delay);
		assert(result == 32'h0FFFFFFF && carry_out == 0 && overflow == 0 && negative == 0  && zero == 0);
		
		// Test overflow
		A = 32'h70000001; B = 32'h70000001;
		#(delay);
		assert(result == 32'hE0000002 && carry_out == 0 && overflow == 1 && negative == 1 && zero == 0);
		
		// Test zero
		A = 32'h00000000; B = 32'h00000000;
		#(delay);
		assert(result == 32'h00000000 && carry_out == 0 && overflow == 0 && negative == 0 && zero == 1);
		
		// Test carry out
		A = 32'hC0000000; B = 32'hC0000000;
		#(delay);
		assert(result == 32'h80000000 && carry_out == 1 && overflow == 0 && negative == 1 && zero == 0);
		
		// Test subtract
		cntrl = ALU_SUBTRACT; 
		A = 32'hC0000000; B = 32'hC0000000;
		#(delay);
		assert(result == 32'h00000000 && carry_out == 1 && overflow == 0 && negative == 0 && zero == 1);
		
		A = 32'h00000000; B = 32'h00000008;
		#(delay);
		assert(result == 32'hFFFFFFF8 && carry_out == 0 && overflow == 0 && negative == 1 && zero == 0);
		
		// Test AND
		cntrl = ALU_AND;
		A = 32'h0F0F0F0F; B = 32'h00F0F0F0;
		#(delay);
		assert(result == 32'h00000000 && negative == 0  && zero == 1);
		
		A = 32'h44444444; B = 64'h44444444;
		#(delay);
		assert(result == 32'h44444444 && negative == 0  && zero == 0);
		
		// Test OR
		cntrl = ALU_OR;
		A = 32'h0F0F0F0F; B = 32'h00F0F0F0;
		#(delay);
		assert(result == 32'h0FFFFFFF && negative == 0  && zero == 0);
		
		A = 32'h00000000; B = 32'h000000000;
		#(delay);
		assert(result == 32'h00000000 && negative == 0 && zero == 1);
		
		// Test XOR
		cntrl = ALU_XOR;
		A = 32'h0F0F0F0F; B = 32'h00F0F0F0;
		#(delay);
		assert(result == 32'h0FFFFFFF && negative == 0  && zero == 0);
		
		A = 32'h00000000; B = 32'h00000000;
		#(delay);
		assert(result == 32'h00000000 && negative == 0 && zero == 1);
		
		A = 32'h44444444; B = 32'h44444444;
		#(delay);
		assert(result == 32'h00000000 && negative == 0  && zero == 1);
		
		// Test Right Shift
		cntrl = ALU_RS;
		ALUOut = 2'b10;
		
		A = 32'h00001000; B = 32'h00000009;
		#(delay);
		assert(result == 32'h00000008);
		
		A = 32'h80000000; B = 32'h00000019;
		#(delay);
		assert(result == 32'h00000040);
		
		// Test Arithmetic Right Shift
		Logical = 0;
		A = 32'h80000000; B = 32'h00000010;
		#(delay);
		assert(result == 32'hFFFF8000);
		
		// Test Left Shift
		cntrl = ALU_LS;
		Logical = 1;
		A = 32'h00001000; B = 32'h00000009;
		#(delay);
		assert(result == 32'h00200000);
		
	end
	
endmodule


