`timescale 1ns/10ps

//CurrBrState handles which type of Br is taken
//Br taken handles whether a Br is taken or not
module instrFetch(clk, rst, UncondBr, BrTaken, Jtype, instruction, imm12, ALUResult, PCs);
	//handling inputs and outputs
	input logic clk, rst, BrTaken, UncondBr, Jtype;
	input logic [11:0] imm12;
	input logic [31:0] ALUResult;
	output logic [31:0] instruction;
	
	//handling PC and CondAddrs wires
	output logic [31:0] PCs;
	logic [63:0] currPC, nextPC, add4PC;
	logic [63:0] imm12ex, imm20ex, uncondBrMux, afterShift, shiftPC, jtypeHandle;
	
	initial currPC = 32'b0;
	assign PC = currPC;
	
	//handling instr fetch
	instructmem fetch (.address(currPC), .instruction, .clk);
	
	//handling PC update
	Adder add4 (.A(currPC), .B(32'd4), .sum(add4PC));
	
	//extended values
	signExtend #(.N(12)) SiEx12 (imm12, imm12ex);
	signExtend #(.N(20)) SiEx20 ({instruction[31], instruction[19:12], instruction[20], instruction[30:21]}, imm20ex);
	
	Adder addShift (.A(currPC), .B(imm12ex), .sum(afterShift));
	
	mux2_1 #(.WIDTH(64)) handlingJtype(.out(jtypeHandle), .i0(imm20ex), .i1({1'b0, ALUResult[30:0]}), .sel(Jtype));
	//handling BrUpdating
	mux2_1 #(.WIDTH(64)) handlingUncondBR (.out(uncondBrMux), .i0(afterShift), .i1(jtypeHandle), .sel(UncondBr));
										
	//BrTaken decide add4PC or shiftPC
	mux2_1 #(.WIDTH(64)) handlingWhichBr(.i0(add4PC), .op1(uncondBrMux), .en(BrTaken), .out(nextPC));
	
	//update PC
	//need to check and see if this works properly
	PC updatePC (.clk, .reset(rst), .oldPC(nextPC), .newPC(currPC));
	
endmodule 

module PC (clk, reset, oldPC, newPC);
	input logic clk, reset;
	input logic [31:0] oldPC;
	output logic [31:0] newPC;
	
	genvar i;
	generate 
		for(i=0; i<32; i++) begin: PCmodule
			D_FF dffCurr (.q(newPC[i]), .d(oldPC[i]), .reset, .clk);
		end
	endgenerate
	
endmodule
