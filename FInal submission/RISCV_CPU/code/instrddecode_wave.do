onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /instrddecode_testbench/clk
add wave -noupdate /instrddecode_testbench/zero
add wave -noupdate /instrddecode_testbench/neg
add wave -noupdate /instrddecode_testbench/overflow
add wave -noupdate /instrddecode_testbench/instr
add wave -noupdate /instrddecode_testbench/RegWrite
add wave -noupdate /instrddecode_testbench/PCSel
add wave -noupdate /instrddecode_testbench/Preshift
add wave -noupdate /instrddecode_testbench/ALUSrc
add wave -noupdate /instrddecode_testbench/Logical
add wave -noupdate /instrddecode_testbench/MemToReg
add wave -noupdate /instrddecode_testbench/MemWrite
add wave -noupdate /instrddecode_testbench/JType
add wave -noupdate /instrddecode_testbench/UnConDBr
add wave -noupdate /instrddecode_testbench/BrTaken
add wave -noupdate /instrddecode_testbench/ImmSize
add wave -noupdate /instrddecode_testbench/ALUOut
add wave -noupdate /instrddecode_testbench/ALUOp
add wave -noupdate /instrddecode_testbench/DataSize
add wave -noupdate /instrddecode_testbench/instrType
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {20 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 272
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {91 ps}
