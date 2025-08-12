`timescale 1ps/1ps

// This file implements a 3:8 decoder. 

module decoder3_8(a, b, c, en, out0, out1, out2, out3, out4, out5, out6, out7);
	input logic a, b, c, en;
	output logic out0, out1, out2, out3, out4, out5, out6, out7;
	logic na, nb, nc, ba, bb, bc;
	
	not #50 n1 (na, a);
	not #50 n2 (nb, b);
	not #50 n3 (nc, c);
	buf #50 b1 (ba, a);
	buf #50 b2 (bb, b);
	buf #50 b3 (bc, c);

	and #50 a1 (out0, na, nb, nc, en);
	and #50 a2 (out1, na, nb, bc, en);
	and #50 a3 (out2, na, bb, nc, en);
	and #50 a4 (out3, na, bb, bc, en);
	and #50 a5 (out4, ba, nb, nc, en);
	and #50 a6 (out5, ba, nb, bc, en);
	and #50 a7 (out6, ba, bb, nc, en);
	and #50 a8 (out7, ba, bb, bc, en);
endmodule

module decoder3_8_testbench();
	logic a, b, c, en;
	logic out0, out1, out2, out3, out4, out5, out6, out7;

	decoder3_8 dut (.a, .b, .c, .en, .out0, .out1, .out2, .out3, .out4, .out5, .out6, .out7);

	initial begin
		// make sure all inputs work
		en=0; a=0; b=0; c=0; #500;
		en=0; a=0; b=0; c=1; #500;
		en=0; a=0; b=1; c=0; #500;
		en=0; a=1; b=0; c=0; #500;
		en=1; a=0; b=0; c=0; #500;
		en=1; a=0; b=0; c=1; #500;
		en=1; a=0; b=1; c=0; #500;
		en=1; a=0; b=1; c=1; #500;
		en=1; a=1; b=0; c=0; #500;
		en=1; a=1; b=0; c=1; #500;
		en=1; a=1; b=1; c=0; #500;
		en=1; a=1; b=1; c=1; #500;
	end
endmodule

