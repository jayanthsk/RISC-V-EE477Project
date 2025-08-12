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

module regfile_testbench();
	
	parameter ClockDelay = 5000;

	logic	[4:0] 	ReadRegister1, ReadRegister2, WriteRegister;
	logic [31:0]	WriteData;
	logic 			RegWrite, clk;
	logic [31:0]	ReadData1, ReadData2;

	integer i;

	// Your register file MUST be named "regfile".
	// Also you must make sure that the port declarations
	// match up with the module instance in this stimulus file.
	regfile dut (.ReadData1, .ReadData2, .WriteData, 
					 .ReadRegister1, .ReadRegister2, .WriteRegister,
					 .RegWrite, .clk);

	// Force %t's to print in a nice format.
	initial $timeformat(-9, 2, " ns", 10);

	initial begin // Set up the clock
		clk <= 0;
		forever #(ClockDelay/2) clk <= ~clk;
	end

	initial begin
		// Try to write the value 0xA0 into register 31.
		// Register 31 should always be at the value of 0.
		RegWrite <= 5'd0;
		ReadRegister1 <= 5'd0;
		ReadRegister2 <= 5'd0;
		WriteRegister <= 5'd0;
		WriteData <= 32'h00000000000000A0;
		@(posedge clk);
		
		$display("%t Attempting overwrite of register 31, which should always be 0", $time);
		RegWrite <= 1;
		@(posedge clk);

		// Write a value into each  register.
		$display("%t Writing pattern to all registers.", $time);
		for (i=1; i<32; i=i+1) begin
			RegWrite <= 0;
			ReadRegister1 <= i-1;
			ReadRegister2 <= i;
			WriteRegister <= i;
			WriteData <= i*32'h0000010204080001;
			@(posedge clk);
			
			RegWrite <= 1;
			@(posedge clk);
		end

		// Go back and verify that the registers
		// retained the data.
		$display("%t Checking pattern.", $time);
		for (i=0; i<32; i=i+1) begin
			RegWrite <= 0;
			ReadRegister1 <= i-1;
			ReadRegister2 <= i;
			WriteRegister <= i;
			WriteData <= i*32'h0000000000000100+i;
			@(posedge clk);
		end
		$stop;
	end
	
endmodule
