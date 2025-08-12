`timescale 1ps/1ps

//EE 477
//Final Project
//By Sai Jayanth Kalisi and Nathan Chung

//Module SCCPU stands for single cycle cpu, which makes this the main 
//file for our program
module SCCPU(rst, clk);
	//the only input for this class is the clk, which will be modulated to test 
	//the benchmarks
	input logic rst, clk;
	
	//handling instrddecode
	logic zero, neg, overflow, carryout;
	logic [31:0] instruction, PCs;
	logic RegWrite, PCSel, Preshift, ALUSrc, Logical, MemToReg, MemWrite, JType, UnConDBr;
	logic [1:0] ImmSize, ALUOut, BrTaken, Btype;
	logic [2:0] ALUOp, DataSize, instrType;
	
	//handling defining type of imm12 and other items
	logic [11:0] imm12;
	logic [19:0] imm20;
	logic [4:0] shamt;
	logic [4:0] rs1, rs2, rd;
	assign shamt = instruction[24:20];
	assign rs1 = instruction[19:15];
	assign rs2 = instruction[24:20];
	assign rd = instruction[11:7];
	
	//handling exec stage
	logic [31:0] rs1_out;
	
	always_comb begin
		case(instrType)
			3'b000: begin
				imm12 = 12'bx;
				imm20 = 20'bx;
			end
			3'b001: begin
				imm12 = instruction[31:20];
				imm20 = 20'bx;
			end
			3'b010: begin
				imm12 = {instruction[31:25], instruction[11:7]};
				imm20 = 20'bx;
			end
			3'b011: begin
				imm12 = {instruction[31], instruction[7], instruction[30:25], instruction[11:8]};
				imm20 = 20'bx;
			end
			3'b100: begin
				imm12 = 12'bx;
				imm20 = instruction[31:12];
			end
			3'b101: begin
				imm12 = 12'bx;
				imm20 = {instruction[31], instruction[19:12], instruction[20], instruction[30:21]};
			end
			default: begin
				imm12 = 12'bx;
				imm20 = 20'bx;
			end
		endcase
	end
	
	//This module will contain only 3 submocules - the so-called datapath and 
	//	controlpath(named instrddecode), as well as instrfetch
	instrFetch IF(.clk, .rst, .UncondBr(UnConDBr), .BrTaken, .Jtype(JType), .Btype, .instruction, .imm12, .rs1_in(rs1_out), .PCs, .zero, .neg, .overflow);
	instrddecode IDCode(.clk, .instr(instruction), .RegWrite, .PCSel, .ImmSize, 
					.Preshift, .ALUSrc, .Logical, .ALUOp, .ALUOut, .MemToReg, .MemWrite, .DataSize,
					.JType, .Btype, .UnConDBr, .BrTaken, .zero, .neg, .overflow, .instrType);
	
	datapath DP(.clk, .rst, .rd, .rs1, .rs2, .PCs, .imm12, .imm20, .shamt, .Preshift, .ALUSrc,
					.RegWrite, .Logical, .MemToReg, .MemWrite, .ImmSize, .ALUOut, .ALUOp, .DataSize, .PC_Sel(PCSel), 
					.rs1_out, .zeroex(zero), .negex(neg), .overflowex(overflow), .coutex(carryout));
	
endmodule 
