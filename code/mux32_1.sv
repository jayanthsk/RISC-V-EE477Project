`timescale 1ps/1ps

// This file implements a 32:1 multiplexor using 4 8:1 multiplexors.

module mux32_1(in, sel, out);
    input logic [31:0] in;
    input logic [4:0] sel;
    output logic out;
    logic [4:0] notSel, bufSel;
    logic en1, en2, en3, en4, outMux1, outMux2, outMux3, outMux4;

    not #50 (notSel[3], sel[3]);
    not #50 (notSel[4], sel[4]);

    buf #50 (bufSel[0], sel[0]);
    buf #50 (bufSel[1], sel[1]);
    buf #50 (bufSel[2], sel[2]);
    buf #50 (bufSel[3], sel[3]);
    buf #50 (bufSel[4], sel[4]);

    and #50 (en1, notSel[3], notSel[4]);
    and #50 (en2, bufSel[3], notSel[4]);
    and #50 (en3, notSel[3], bufSel[4]);
    and #50 (en4, bufSel[3], bufSel[4]);

    mux8_1 mux1(.in(in[7:0])  , .sel(sel[2:0]), .en(en1), .out(outMux1));
    mux8_1 mux2(.in(in[15:8]) , .sel(sel[2:0]), .en(en2), .out(outMux2));
    mux8_1 mux3(.in(in[23:16]), .sel(sel[2:0]), .en(en3), .out(outMux3));
    mux8_1 mux4(.in(in[31:24]), .sel(sel[2:0]), .en(en4), .out(outMux4));

    or #50 (out, outMux1, outMux2, outMux3, outMux4);
endmodule
	
module mux32_1_testbench();
	logic [31:0] in;
	logic [4:0] sel;
	logic out;
	
	mux32_1 dut (.in, .sel, .out);
	
	int i;
	
	initial begin
		// initialize input
		in = 32'b10101010101010101010101010101010; sel = 0; #500;
		
		// check to see values to make sure it works
		for(int i = 0; i < 32; i++) begin
			sel = i; #1000;
		end	
	end
endmodule
