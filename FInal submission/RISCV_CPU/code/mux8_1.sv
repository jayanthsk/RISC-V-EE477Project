`timescale 1ps/1ps

// This file implements a 8:1 multiplexor.

module mux8_1(in, sel, en, out);
	input logic [7:0] in;
	input logic [2:0] sel;
	input logic en;
	output logic out;
	logic [7:0] notSel, bufSel, andOut;
	logic orOut1, orOut2, orOut3;
	
	not #50 (notSel[0], sel[0]);
	not #50 (notSel[1], sel[1]);
	not #50 (notSel[2], sel[2]);
	
	buf #50 (bufSel[0], sel[0]);
	buf #50 (bufSel[1], sel[1]);
	buf #50 (bufSel[2], sel[2]);
	
	and #50 (andOut[0], notSel[0], notSel[1], notSel[2], in[0]);
	and #50 (andOut[1], bufSel[0], notSel[1], notSel[2], in[1]);
	and #50 (andOut[2], notSel[0], bufSel[1], notSel[2], in[2]);
	and #50 (andOut[3], bufSel[0], bufSel[1], notSel[2], in[3]);
	and #50 (andOut[4], notSel[0], notSel[1], bufSel[2], in[4]);
	and #50 (andOut[5], bufSel[0], notSel[1], bufSel[2], in[5]);
	and #50 (andOut[6], notSel[0], bufSel[1], bufSel[2], in[6]);
	and #50 (andOut[7], bufSel[0], bufSel[1], bufSel[2], in[7]);
	
	or #50 (orOut1, andOut[0],  andOut[1], andOut[2], andOut[3]);
	or #50 (orOut2, andOut[4],  andOut[5], andOut[6], andOut[7]);
	// orOut3 is mux output
	or #50 (orOut3, orOut1, orOut2);
	// only output if enabled
	and #50 (out, orOut3, en);
endmodule

module mux8_1_testbench();
	logic [7:0] in;
	logic [2:0] sel;
	logic en;
	logic out;
	
	mux8_1 dut (.in, .sel, .en, .out);
	
	integer i;
	
	initial begin
		// initialize values
		in = 8'b10101010; sel = 0; en = 1; #300;
		
		// check values to make sure they work
		sel = 1; #300;
		sel = 2; #300;
		sel = 3; #300;
		sel = 4; #300;
		sel = 5; #300;
		sel = 6; #300;
		sel = 7; #300;
		en = 0; #500;
	end
endmodule
