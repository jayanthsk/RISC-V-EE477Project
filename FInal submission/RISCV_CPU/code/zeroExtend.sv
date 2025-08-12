`timescale 1ps/1ps

// Zero extends an input to 32 bits

module zeroExtend #(parameter WIDTH=1) (in, out);

	input logic [WIDTH - 1:0] in;
	output logic [31:0] out;
	
	// Set rest of the bits to 0
	assign out = {{32-WIDTH{1'b0}}, in};
	
endmodule

module zeroExtend_testbench();

    logic [4:0] in;
    logic [31:0] out;

    zeroExtend #(.WIDTH(5)) dut (.in, .out);

    initial begin
        in = 5'b11100;
        #1000;
    end
	 
endmodule

//sign extends input to 64 bits
module signExtend #(parameter N=1) (in, out);

	input logic [N - 1:0] in;
	output logic [31:0] out;
	logic [63:0] preout;
	
	// Set rest of bits to the input's most significant bit
	assign preout = {{32-N{in[N-1]}}, in};
	assign out = preout[31:0];
endmodule
      

