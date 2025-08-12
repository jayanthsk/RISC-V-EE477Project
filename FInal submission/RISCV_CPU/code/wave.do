onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /datapath_testbench/ClockDelay
add wave -noupdate /datapath_testbench/clk
add wave -noupdate /datapath_testbench/rst
add wave -noupdate /datapath_testbench/PCs
add wave -noupdate /datapath_testbench/shamt
add wave -noupdate /datapath_testbench/rs1
add wave -noupdate -radix unsigned /datapath_testbench/rs2
add wave -noupdate -radix decimal /datapath_testbench/rd
add wave -noupdate -radix decimal /datapath_testbench/imm12
add wave -noupdate /datapath_testbench/imm20
add wave -noupdate /datapath_testbench/PCToReg
add wave -noupdate /datapath_testbench/Preshift
add wave -noupdate /datapath_testbench/ALUSrc
add wave -noupdate /datapath_testbench/RegWrite
add wave -noupdate /datapath_testbench/Logical
add wave -noupdate /datapath_testbench/MemToReg
add wave -noupdate /datapath_testbench/MemWrite
add wave -noupdate /datapath_testbench/PC_Sel
add wave -noupdate /datapath_testbench/ImmSize
add wave -noupdate /datapath_testbench/dp/A
add wave -noupdate /datapath_testbench/dp/B
add wave -noupdate /datapath_testbench/dp/forwardModule/ALUAForwardSel
add wave -noupdate /datapath_testbench/dp/ForwardDa
add wave -noupdate /datapath_testbench/dp/forwardModule/ALUBForwardSel
add wave -noupdate /datapath_testbench/dp/ForwardDb
add wave -noupdate /datapath_testbench/ALUOut
add wave -noupdate /datapath_testbench/ALUOp
add wave -noupdate /datapath_testbench/DataSize
add wave -noupdate -radix decimal /datapath_testbench/dp/exA
add wave -noupdate -radix decimal /datapath_testbench/dp/exB
add wave -noupdate -radix decimal /datapath_testbench/ALUResult
add wave -noupdate -radix decimal /datapath_testbench/dp/MemAluResult
add wave -noupdate /datapath_testbench/dp/memDb
add wave -noupdate -radix unsigned {/datapath_testbench/dp/dmm/mem[0]}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[21]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[20]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[19]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[18]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[17]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[16]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[15]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[14]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[13]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[12]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[11]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[10]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[9]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[8]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[7]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[6]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[5]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[4]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[3]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[2]/regis/out}
add wave -noupdate -radix decimal {/datapath_testbench/dp/rf/eachRegister[1]/regis/out}
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {5198104 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 273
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
WaveRestoreZoom {5145199 ps} {5250199 ps}
