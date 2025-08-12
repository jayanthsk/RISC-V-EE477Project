`timescale 1ps/1ps

// Mux with 4 inputs and 1 output

module mux4_1 #(parameter WIDTH=1) (out, i0, i1, i2, i3, sel);

	output logic [WIDTH - 1: 0]out;
	input logic [WIDTH - 1: 0] i0, i1, i2, i3; 
	input logic [1:0] sel;
	logic [WIDTH - 1: 0] muxOut1, muxOut2;

	mux2_1 #(.WIDTH(WIDTH)) mux1 (.out(muxOut1), .i0, .i1, .sel(sel[0]));
	
	mux2_1 #(.WIDTH(WIDTH)) mux2 (.out(muxOut2), .i0(i2), .i1(i3), .sel(sel[0]));
	
	mux2_1 #(.WIDTH(WIDTH)) mux3 (.out, .i0(muxOut1), .i1(muxOut2), .sel(sel[1]));
	 
endmodule

// Testbench for mux4_1
module mux4_1_testbench();

    logic [2:0] i0, i1, i2, i3;
    logic [2:0] out;
	 logic [1:0] sel;

    mux4_1 #(.WIDTH(3)) dut (.out, .i0, .i1, .i2, .i3, .sel);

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
