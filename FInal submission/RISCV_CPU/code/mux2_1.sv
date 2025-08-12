`timescale 1ps/1ps

// Mux with 2 inputs and 1 output

module mux2_1 #(parameter WIDTH=1) (out, i0, i1, sel);

    output logic [WIDTH - 1: 0]out;
    input logic [WIDTH - 1: 0] i0, i1; 
	 input logic sel;
    logic [WIDTH - 1: 0] andOut1, andOut2;
	 logic notSel, bufSel;

    not #50 n1 (notSel, sel);
    buf #50 buffer (bufSel, sel);

    // if select is 1, we want to output i1. andOut2 is whatever i1 is.
    // if select is 0, we want to output i0. andOut1 is whatever i0 is. 
	 genvar i; 
	 generate 
		for(i = 0; i < WIDTH; i++) begin : eachAnd
			and #50 andGate(andOut2[i], i1[i], bufSel);
		end 
	 endgenerate

	 generate 
		for(i = 0; i < WIDTH; i++) begin : eachAnd1
			and #50 andGate1(andOut1[i], i0[i], notSel);
		end 
	 endgenerate
	 
	 generate 
		for(i = 0; i < WIDTH; i++) begin : eachOr
			or #50 orGate(out[i], andOut1[i], andOut2[i]);
		end 
	 endgenerate
	 
endmodule

// Testbench for mux2_1
module mux2_1_testbench();

    logic [2:0] i0, i1;
    logic [2:0] out;
	 logic sel;

    mux2_1 #(.WIDTH(3)) dut (.out, .i0, .i1, .sel);

    // Test every combination of inputs
    initial begin
        sel=0; i0=0; i1=0; #500;
        sel=0; i0=0; i1=1; #500;
        sel=0; i0=1; i1=0; #500;
        sel=0; i0=1; i1=1; #500;
        sel=1; i0=0; i1=0; #500;
        sel=1; i0=0; i1=1; #500;
        sel=1; i0=1; i1=0; #500;
        sel=1; i0=1; i1=1; #500;
        sel=1; i0=0; i1=1; #500;
        sel=0; i0=1; i1=1; #500;
		  sel=0; i0=6; i1=3; #500;
    end
	 
endmodule
