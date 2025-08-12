`timescale 1ps/1ps

// This file implements a 2:4 decoder.

module decoder2_4(a, b, out0, out1, out2, out3);
	input logic a, b;
	output logic out0, out1, out2, out3;
	logic na, nb, ba, bb;
	
	not #50 n1 (na, a);
	not #50 n2 (nb, b);
	buf #50 b1 (ba, a);
	buf #50 b2 (bb, b);

	and #50 a1 (out0, na, nb);
	and #50 a2 (out1, na, bb);
	and #50 a3 (out2, ba, nb);
	and #50 a4 (out3, ba, bb);
endmodule

module decoder2_4_testbench();
	logic a, b;
	logic out0, out1, out2, out3;

	decoder2_4 dut (.a, .b, .out0, .out1, .out2, .out3);

	initial begin
		// make sure all inputs work
		a=0; b=0; #500;
		a=0; b=1; #500;
		a=1; b=0; #500;
		a=1; b=1; #500;
	end
endmodule

