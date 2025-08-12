`timescale 1ps/1ps

// Zero extends an input to 64 bits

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
module signExtend #(parameter N = 19) (initialValue, finalizedValue);
	input logic [N-1:0] initialValue;
	output logic [31:0] finalizedValue;
	
	assign finalizedValue = 32'(signed'(initialValue));
endmodule 
      

module seTB();	
	logic [63:0] FV1, FV2, FV3, FV4, FV5;
	
	signExtend #(.N(1)) SETB1 ('0, FV1);
	signExtend #(.N(4)) SETB2 (4'b0111, FV2);
	signExtend #(.N(4)) SETB3 (4'b1000, FV3);
	signExtend #(.N(48)) SETB4 (48'hBBBBCCCCAAAA, FV4);
	signExtend #(.N(63)) SETB5 ('0, FV5);
	
endmodule 
