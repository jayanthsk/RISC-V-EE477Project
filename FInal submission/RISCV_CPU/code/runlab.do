# Create work library
vlib work

# Compile Verilog
#     All Verilog files that are part of this design should have
#     their own "vlog" line below.
vlog "./mux2_1.sv"
vlog "./mux4_1.sv"
vlog "./dff.sv"
vlog "./register.sv"
vlog "./decoder5_32.sv"
vlog "./enableDFF.sv"
vlog "./decoder3_8.sv"
vlog "./decoder2_4.sv"
vlog "./mux8_1.sv"
vlog "./mux32_1.sv"
vlog "./mux32x32_1.sv"
vlog "./regfile.sv"
vlog "./fullAdder.sv"
vlog "./adder_subtractor.sv"
vlog "./alu.sv"
vlog "./alu_slice.sv"
vlog "./datamem.sv"
vlog "./instructmem.sv"
vlog "./math.sv"
vlog "./zeroExtend.sv"
vlog "./datapath.sv"
vlog "./Instrddecode.sv"
vlog "./instructmem.sv"
vlog "./SCCPU.sv"
vlog "./instrFetch.sv"
vlog "./forwarding.sv"


# Call vsim to invoke simulator
#     Make sure the last item on the line is the name of the
#     testbench module you want to execute.
vsim -voptargs="+acc" -t 1ps -lib work SCCPU_testbench

# Source the wave do file
#     This should be the file that sets up the signal window for
#     the module you are testing.
do SCCPU_wave.do

# Set the window types
view wave
view structure
view signals

# Run the simulation
run -all

# End
