`timescale 1ps/1ps

// Module for an enabled DFF

module enableDFF(q, d, en, reset, clk);
    
	 input logic d, en, reset, clk;
    output logic q;
    logic muxOut, dffOut;

    // Use mux to set DFF to incoming value only if enabled
    mux2_1 enableMux(.out(muxOut), .i0(q), .i1(d), .sel(en));
    D_FF d_ff(.q, .d(muxOut), .reset, .clk);
	 
endmodule

// Testbench for enableDFF
module enableDFF_testbench();

    logic d, en, reset, clk;
    logic q;

    enableDFF dut (.q, .d, .en, .reset, .clk);

    // Set up the clock.
    parameter CLOCK_PERIOD=100;
    initial begin
        clk <= 0;
        forever #(CLOCK_PERIOD/2) clk <= ~clk;
    end

    initial begin
        // Reset and set enable to 0
        reset = 1; en = 0; @(posedge clk);
        reset = 0;
        // Check DFF does not accept inputs while not enabled
        d = 1; #500;
        d = 0; #500;
        // Enable
        en = 1; #500;
        // Check to see if DFF accepts input
        d = 1; #500;
        en = 0; #500;
        d = 0; #500;
        en = 1; #500;
    end
	 
endmodule
