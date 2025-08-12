onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /instrFetch_testbench/ClockDelay
add wave -noupdate /instrFetch_testbench/clk
add wave -noupdate /instrFetch_testbench/rst
add wave -noupdate /instrFetch_testbench/BrTaken
add wave -noupdate /instrFetch_testbench/UncondBr
add wave -noupdate /instrFetch_testbench/Jtype
add wave -noupdate -radix decimal /instrFetch_testbench/imm12
add wave -noupdate /instrFetch_testbench/rs1_in
add wave -noupdate /instrFetch_testbench/instruction
add wave -noupdate -radix decimal /instrFetch_testbench/PCs
add wave -noupdate -radix decimal /instrFetch_testbench/dut/addShift/B
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {13849 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 217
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
WaveRestoreZoom {0 ps} {115500 ps}
