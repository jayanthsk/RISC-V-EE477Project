`timescale 1ps/1ps

// Sign extends an input to 64 bits

module signExtend #(parameter WIDTH=1) (in, out);

	input logic [WIDTH - 1:0] in;
	output logic [63:0] out;
	
	// Set rest of bits to the input's most significant bit
	assign out = {{64-WIDTH{in[WIDTH-1]}}, in};
	
endmodule

module signExtend_testbench();
    
	 logic [4:0] in;
    logic [63:0] out;

    signExtend #(.WIDTH(5)) dut (.in, .out);

    initial begin
        in = 5'b11100;
        #1000;
    end
	 
endmodule
