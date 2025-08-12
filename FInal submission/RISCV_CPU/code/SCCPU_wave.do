onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /SCCPU_testbench/clk
add wave -noupdate /SCCPU_testbench/dut/IDCode/instr
add wave -noupdate -radix unsigned /SCCPU_testbench/dut/rd
add wave -noupdate -radix unsigned /SCCPU_testbench/dut/rs1
add wave -noupdate -radix unsigned /SCCPU_testbench/dut/rs2
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/imm12
add wave -noupdate /SCCPU_testbench/dut/DP/imm20
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/ALUAForwardSel
add wave -noupdate /SCCPU_testbench/dut/DP/ALUBForwardSel
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/ForwardDa
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/ForwardDb
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/A
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/B
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/exA
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/exB
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/AluResult
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/writeBackValueMem
add wave -noupdate -radix decimal /SCCPU_testbench/dut/DP/memDb
add wave -noupdate -radix unsigned /SCCPU_testbench/dut/IF/PCs
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[1]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[2]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[3]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[4]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[5]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[6]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[7]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[8]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[9]/regis/out}
add wave -noupdate -radix decimal -childformat {{{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[31]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[30]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[29]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[28]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[27]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[26]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[25]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[24]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[23]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[22]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[21]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[20]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[19]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[18]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[17]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[16]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[15]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[14]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[13]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[12]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[11]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[10]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[9]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[8]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[7]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[6]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[5]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[4]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[3]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[2]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[1]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[0]} -radix decimal}} -subitemconfig {{/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[31]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[30]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[29]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[28]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[27]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[26]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[25]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[24]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[23]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[22]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[21]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[20]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[19]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[18]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[17]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[16]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[15]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[14]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[13]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[12]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[11]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[10]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[9]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[8]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[7]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[6]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[5]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[4]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[3]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[2]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[1]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out[0]} {-height 15 -radix decimal}} {/SCCPU_testbench/dut/DP/rf/eachRegister[10]/regis/out}
add wave -noupdate -radix decimal -childformat {{{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[31]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[30]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[29]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[28]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[27]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[26]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[25]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[24]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[23]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[22]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[21]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[20]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[19]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[18]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[17]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[16]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[15]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[14]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[13]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[12]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[11]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[10]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[9]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[8]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[7]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[6]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[5]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[4]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[3]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[2]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[1]} -radix decimal} {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[0]} -radix decimal}} -subitemconfig {{/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[31]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[30]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[29]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[28]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[27]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[26]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[25]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[24]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[23]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[22]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[21]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[20]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[19]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[18]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[17]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[16]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[15]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[14]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[13]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[12]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[11]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[10]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[9]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[8]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[7]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[6]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[5]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[4]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[3]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[2]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[1]} {-height 15 -radix decimal} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out[0]} {-height 15 -radix decimal}} {/SCCPU_testbench/dut/DP/rf/eachRegister[11]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[12]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[13]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[14]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[15]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[16]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[17]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[18]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[19]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/rf/eachRegister[20]/regis/out}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/dmm/mem[0]}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/dmm/mem[8]}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/dmm/mem[16]}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/dmm/mem[24]}
add wave -noupdate -radix unsigned -childformat {{{/SCCPU_testbench/dut/DP/dmm/mem[32][7]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][6]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][5]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][4]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][3]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][2]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][1]} -radix unsigned} {{/SCCPU_testbench/dut/DP/dmm/mem[32][0]} -radix unsigned}} -subitemconfig {{/SCCPU_testbench/dut/DP/dmm/mem[32][7]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][6]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][5]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][4]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][3]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][2]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][1]} {-height 15 -radix unsigned} {/SCCPU_testbench/dut/DP/dmm/mem[32][0]} {-height 15 -radix unsigned}} {/SCCPU_testbench/dut/DP/dmm/mem[32]}
add wave -noupdate -radix decimal {/SCCPU_testbench/dut/DP/dmm/mem[33]}
add wave -noupdate /SCCPU_testbench/dut/IDCode/RegWrite
add wave -noupdate /SCCPU_testbench/dut/IDCode/PCSel
add wave -noupdate /SCCPU_testbench/dut/IDCode/Preshift
add wave -noupdate /SCCPU_testbench/dut/IDCode/ALUSrc
add wave -noupdate /SCCPU_testbench/dut/IDCode/Logical
add wave -noupdate /SCCPU_testbench/dut/IDCode/MemToReg
add wave -noupdate /SCCPU_testbench/dut/IDCode/MemWrite
add wave -noupdate /SCCPU_testbench/dut/IDCode/JType
add wave -noupdate /SCCPU_testbench/dut/IDCode/UnConDBr
add wave -noupdate /SCCPU_testbench/dut/IDCode/BrTaken
add wave -noupdate /SCCPU_testbench/dut/IF/BrTakenSignal
add wave -noupdate /SCCPU_testbench/dut/IF/Btype
add wave -noupdate /SCCPU_testbench/dut/IF/BtypeSignal
add wave -noupdate /SCCPU_testbench/dut/IF/branching
add wave -noupdate /SCCPU_testbench/dut/IF/UncondBrSignal
add wave -noupdate /SCCPU_testbench/dut/IF/comparator
add wave -noupdate -radix decimal /SCCPU_testbench/dut/IF/nextPC
add wave -noupdate -radix decimal /SCCPU_testbench/dut/IF/afterShift
add wave -noupdate -radix decimal /SCCPU_testbench/dut/IF/addShift/A
add wave -noupdate -radix decimal /SCCPU_testbench/dut/IF/addShift/B
add wave -noupdate /SCCPU_testbench/dut/IDCode/ImmSize
add wave -noupdate /SCCPU_testbench/dut/IDCode/ALUOut
add wave -noupdate /SCCPU_testbench/dut/IDCode/ALUOp
add wave -noupdate /SCCPU_testbench/dut/IDCode/DataSize
add wave -noupdate /SCCPU_testbench/dut/IDCode/instrType
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {37361 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 295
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
WaveRestoreZoom {0 ps} {105 ns}
