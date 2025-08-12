`timescale 1ps/1ps

// This file manages the implementation of an ARM 64-bit Register. It uses registers composed of 
// D flip-flops, a 5:32 enabled decoder to select which register to write to, as well as two large 
// 32x64 to 64 multiplexors to select which registers to read from. 

module regfile (ReadData1, ReadData2, WriteData, 
					 ReadRegister1, ReadRegister2, WriteRegister,
					 RegWrite, clk);

	input logic clk;
	input logic [4:0] WriteRegister, ReadRegister1, ReadRegister2;
	input logic RegWrite;
	input logic [31:0] WriteData;
	output logic [31:0] ReadData1, ReadData2;
	
	// stores the decoder output to enable the registers
	logic [31:0] regEnable;
	// stores the output of all 32 64-bit registers
	logic [31:0][31:0] regOut;

	// use decoder to select which register to write to
	decoder5_32 decoder(.WriteRegister, .RegWrite, .out(regEnable));
	
	// initializes all registers except for register 0
	genvar i; 
	generate 
	 for(i = 1; i < 32; i++) begin : eachRegister 
		register regis (.in(WriteData), .out(regOut[i]), .writeEnable(regEnable[i]), .reset(1'b0), .clk); 
	 end 
	endgenerate
	
	// initializes register 0 so that it always outputs 0
	assign regOut[0] = 32'd0;
	
	// initializes both muxes to select which register to read
	mux32x32_1 mux1 (.in(regOut), .sel(ReadRegister1), .out(ReadData1));
	mux32x32_1 mux2 (.in(regOut), .sel(ReadRegister2), .out(ReadData2));
endmodule
