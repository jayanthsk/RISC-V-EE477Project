`timescale 1ps/1ps

// This file implements a 5:32 decoder using four 3:8 decoders, as well as one 2:4 decoder.

module decoder5_32(WriteRegister, RegWrite, out);
	
	input logic [4:0] WriteRegister;
	input logic RegWrite;
	output logic [31:0] out;
	
	logic [3:0] decodeEnable; // logic to store which decoder3_8 should be enabled based on WriteRegister
	logic [3:0] regEnable;	  // logic to store if decoder output should be enabled
	
	decoder2_4 d24(.a(WriteRegister[4]), .b(WriteRegister[3]), .out0(decodeEnable[0]), 
						.out1(decodeEnable[1]), .out2(decodeEnable[2]), .out3(decodeEnable[3]));
	
	and #50 (regEnable[0], decodeEnable[0], RegWrite);
	and #50 (regEnable[1], decodeEnable[1], RegWrite);
	and #50 (regEnable[2], decodeEnable[2], RegWrite);
	and #50 (regEnable[3], decodeEnable[3], RegWrite);
	
	genvar i; 

	generate 
		for(i = 0; i < 4; i++) begin : eachDec 
			decoder3_8 d38_1(.a(WriteRegister[2]), .b(WriteRegister[1]), .c(WriteRegister[0]), .en(regEnable[i]), 
								  .out0(out[8 * i]), .out1(out[8 * i + 1]), .out2(out[8 * i + 2]), .out3(out[8 * i + 3]), 
								  .out4(out[8 * i + 4]), .out5(out[8 * i + 5]), .out6(out[8 * i + 6]), .out7(out[8 * i + 7])); 
		end 
	endgenerate 
	
endmodule

module decoder5_32_testbench();
	
	logic [4:0] WriteRegister;
	logic RegWrite;
	logic [31:0] out;
	
	decoder5_32 dut(.WriteRegister, .RegWrite, .out);
	integer i;
	initial begin
		// initialize variables
		WriteRegister = 0; RegWrite = 1; #50;
		
		// cycle through all inputs to make sure each one works
		for(int i = 0; i < 32; i++) begin
			WriteRegister = i; #500;
		end
		
		// make sure output is 0 when RegWrite is 0
		RegWrite = 0; #500;
	end
	
endmodule

