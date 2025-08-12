`timescale 1ps/1ps

//CurrBrState handles which type of Br is taken
//Br taken handles whether a Br is taken or not
module instrFetch(clk, rst, UncondBr, BrTaken, Jtype, Btype, instruction, imm12, rs1_in, PCs, zero, neg, overflow);
	//handling inputs and outputs
	input logic clk, rst, UncondBr, Jtype, zero, neg, overflow;
	input logic [1:0] BrTaken, Btype;
	input logic [11:0] imm12;
	input logic [31:0] rs1_in;
	output logic [31:0] instruction;
	
	//handling PC and CondAddrs wires
	output logic [31:0] PCs;
	logic [31:0] currPC, nextPC, add4PC, oldPC, rs1Ex;
	logic [31:0] imm12ex, imm20ex, uncondBrMux, afterShift, shiftPC, jtypeHandle, jalrAddress;
	logic branching;
	
	// Pipeline logic
	logic [1:0] BrTakenSignal, BtypeSignal;
	logic [31:0] imm20Signal;
	logic [11:0] imm12Signal;
	logic UncondBrSignal, JtypeSignal, comparator;
	assign PCs = currPC;
	
	//handling instr fetch
	instructmem fetch (.address(currPC), .instruction, .clk);
	
	// Pipeline Registers
	register #(.WIDTH(2)) BrTaken_Reg (BrTaken, BrTakenSignal, 1'b1, 1'b0, clk);
	register #(.WIDTH(1)) UncondBr_Reg (UncondBr, UncondBrSignal, 1'b1, 1'b0, clk);
	register #(.WIDTH(1)) Jtype_Reg (Jtype, JtypeSignal, 1'b1, 1'b0, clk);
	register #(.WIDTH(2)) Btype_Reg (Btype, BtypeSignal, 1'b1, 1'b0, clk);
	register #(.WIDTH(12)) imm12_Reg (imm12, imm12Signal, 1'b1, 1'b0, clk);
	register #(.WIDTH(32)) imm20_Reg (imm20ex, imm20Signal, 1'b1, 1'b0, clk);
	register #(.WIDTH(32)) rs1_Reg (rs1_in, rs1Ex, 1'b1, 1'b0, clk);
	
	//handling PC update
	Adder add4 (.A(currPC), .B(32'd4), .sum(add4PC));
	
	//extended values
	signExtend #(.N(12)) SiEx12 (imm12Signal, imm12ex);
	signExtend #(.N(20)) SiEx20 ({instruction[31], instruction[19:12], instruction[20], instruction[30:21]}, imm20ex);
	
	// Add imm12 with PC, imm12 needs to be shifted left by 1
	Adder addShift (.A(oldPC), .B({imm12ex[30:0],1'b0}), .sum(afterShift));
	// Add imm12 with rs1
	Adder jalrAdder (.A(imm12ex), .B(rs1Ex), .sum(jalrAddress));
	
	mux2_1 #(.WIDTH(32)) handlingJtype(.out(jtypeHandle), .i0({imm20Signal[30:0],1'b0}), .i1({jalrAddress[31:1], 1'b0}), .sel(JtypeSignal));
	//handling BrUpdating
	mux2_1 #(.WIDTH(32)) handlingUncondBR (.out(uncondBrMux), .i0(afterShift), .i1(jtypeHandle), .sel(UncondBrSignal));
	
	mux4_1 #(.WIDTH(1)) BranchComparatorMux(.out(comparator), .i0(zero), .i1(!zero), .i2(neg^overflow), .i3(!(neg^overflow)), .sel(BtypeSignal));	
	
	// Mux to choose branch type
	mux4_1 #(.WIDTH(1)) BranchTypeMux(.out(branching), .i0(1'b0), .i1(1'b1), .i2(comparator), .i3(1'b0), .sel(BrTakenSignal));	
	//BrTaken decide add4PC or shiftPC
	mux2_1 #(.WIDTH(64)) handlingWhichBr( .out(nextPC), .i0(add4PC), .i1(uncondBrMux), .sel(branching));
	
	//update PC
	// Register for PC
	register PC_reg (.in(nextPC), .out(currPC), .writeEnable(1'b1), .reset(rst), .clk); 
	
	// Hold on to last PC for branching
	register oldPC_reg (.in(currPC), .out(oldPC), .writeEnable(1'b1), .reset(rst), .clk); 
	
endmodule 

module instrFetch_testbench();
	//handling inputs and outputs
	logic clk, rst, UncondBr, Jtype, zero, neg, overflow;
	logic [1:0] BrTaken, Btype;
	logic [11:0] imm12;
	logic [31:0] rs1_in;
	logic [31:0] instruction;
	
	//handling PC and CondAddrs wires
	logic [31:0] PCs;

	instrFetch dut(.clk, .rst, .UncondBr, .BrTaken, .Jtype, .Btype, .instruction, .imm12, .rs1_in, .PCs, .zero, .neg, .overflow);
	parameter ClockDelay = 10000;
	initial begin // Set up the clock
		clk <= 0;
		forever #(ClockDelay/2) clk <= ~clk;
	end
	
	initial begin
		rst <= 1; @(posedge clk); 
		// Test PC Incrementing
		rst <= 0;
		BrTaken <= 0; UncondBr <= 0; Jtype <= 0; 
		imm12 = 12'd0; rs1_in <= 32'd0; 
		@(posedge clk);
		@(posedge clk);
		@(posedge clk);
		
		// Test B. branches
		BrTaken <= 1; UncondBr <= 0; Jtype <= 0; 
		imm12 = 12'd8; rs1_in <= 32'd0; 
		@(posedge clk);
		
		BrTaken <= 0; UncondBr <= 0; Jtype <= 0; 
		imm12 = 12'd0; rs1_in <= 32'd0; 	
		@(posedge clk);
		@(posedge clk);
		@(posedge clk);
		
		// Test JALR branch
		BrTaken <= 1; UncondBr <= 1; Jtype <= 1; 
		imm12 = 12'd40; rs1_in <= 32'd8; 
		@(posedge clk);	
		BrTaken <= 0; 
		@(posedge clk);
		@(posedge clk);
		@(posedge clk);
		
	end
	
endmodule


