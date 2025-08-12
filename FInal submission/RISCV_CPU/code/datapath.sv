`timescale 1ps/1ps

module datapath(clk, rst, rd, rs1, rs2, PCs, imm12, imm20, shamt, Preshift, ALUSrc,
					RegWrite, Logical, MemToReg, MemWrite, ImmSize, ALUOut, ALUOp, DataSize, PC_Sel, 
					rs1_out, zeroex, negex, overflowex, coutex);
		
		//main input logic 
		input logic clk, rst;
		input logic [31:0] PCs;
		
		//instruction parts
		input logic [4:0] shamt;
		input logic [4:0] rs1, rs2, rd;
		input logic [11:0] imm12;
		input logic [19:0] imm20;
		
		//flags
		input logic Preshift, ALUSrc, RegWrite, Logical, MemToReg, MemWrite, PC_Sel;
		input logic [1:0] ImmSize, ALUOut;
		input logic [2:0] ALUOp, DataSize;

		//output logic
		output logic [31:0] rs1_out;
		output logic zeroex, negex, overflowex, coutex;
		
		//regfile logic
		logic [31:0] Da, Db, A, B, imm20ex, imm12ex, shamtex, immsizeout, isopreshiftin, isoout;
		
		//exec logic
		logic [31:0] exA, exB, exDb, AluResult, PCEX;
		logic WriteEnEx, LogicalEx, MemToRegEx, MemWriteEx, PCtoREGEX;
		logic [2:0] ALUOpEx, DataSizeEx;
		logic [1:0] ALUOutEx;
		logic [4:0] rdex;
		
		//mem logic
		logic [31:0] MemAluResult, memDb, memReadData, writeBackValueMem, writeBackValueOverall, PCMEM;
		logic WriteEnMem, MemToRegMem, MemWriteMem, PCtoREGMEM;
		logic [2:0] DataSizeMem;
		logic [4:0] rdMem;
		
		//forwarding logic
		logic [31:0] ALUForward, WriteBackForward, ForwardDa, ForwardDb;
		logic [1:0] ALUAForwardSel, ALUBForwardSel;
		
		//handling regfile stuff
		regfile rf(.ReadData1(Da), .ReadData2(Db), .WriteData(writeBackValueMem), 
					 .ReadRegister1(rs1), .ReadRegister2(rs2), .WriteRegister(rdMem),
					 .RegWrite(WriteEnMem), .clk);
				//handling sel for A
		mux2_1 #(.WIDTH(32)) handlingPCsel (.out(A), .i0(ForwardDa), .i1(PCs[31:0]), .sel(PC_Sel));
		
				//handling sel for B
		zeroExtend #(.WIDTH(20)) zex20 (.in(imm20), .out(imm20ex));
		signExtend #(.N(12)) sex12 (imm12, imm12ex);
		zeroExtend #(.WIDTH(5)) zex5 (.in(shamt), .out(shamtex));
		mux4_1 #(.WIDTH(32)) handlingImmsize (immsizeout, imm20ex, imm12ex, shamtex, 32'd4, ImmSize);
		assign isopreshiftin = {immsizeout, {12{1'b0}}};
		mux2_1 #(.WIDTH(32)) handlingpreshift (isoout, immsizeout, isopreshiftin, Preshift);
		mux2_1 #(.WIDTH(32)) handlingALUSRC (B, ForwardDb, isoout, ALUSrc);
		
		// Muxes to choose between forwarded and non-forwarded values
		mux4_1 #(.WIDTH(32)) ALUAMux(.out(ForwardDa), .i0(Da), .i1(ALUForward), .i2(WriteBackForward), .i3(32'd0), .sel(ALUAForwardSel));
		mux4_1 #(.WIDTH(32)) ALUBMux(.out(ForwardDb), .i0(Db), .i1(ALUForward), .i2(WriteBackForward), .i3(32'd0), .sel(ALUBForwardSel));
		
		assign rs1_out = ForwardDa;
		
		//handling registers between steps
		//this step is between IF/Reg to exec
		register #(.WIDTH(32)) AtoEXA (A, exA, 1'b1, 1'b0, clk);
		register #(.WIDTH(32)) BtoEXB (B, exB, 1'b1, 1'b0, clk);	
		register #(.WIDTH(32)) DbtoEXDb (ForwardDb, exDb, 1'b1, 1'b0, clk);	
		register #(.WIDTH(32)) PCtoEXPC (PCs[31:0], PCEX, 1'b1, 1'b0, clk);	
		register #(.WIDTH(5)) rdToEXRD (rd, rdex, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) WENtoWENEX (RegWrite, WriteEnEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) LOGtoLOGEX (Logical, LogicalEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) MWtoMWEX (MemToReg, MemToRegEx, 1'b1, 1'b0, clk);
		//register #(.WIDTH(1)) PCRegtoPCRegex (PCToReg, PCtoREGEX, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) M2RtoM2REX (MemWrite, MemWriteEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(2)) ALUtoALUOEX (ALUOut, ALUOutEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(3)) ALUOtoALUOpEX (ALUOp, ALUOpEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(3)) DStoDSEX (DataSize, DataSizeEx, 1'b1, 1'b0, clk);
		
		//Handling EX
		alu ALUPLUSSHIFT(exA, exB, ALUOpEx, ALUOutEx, LogicalEx, AluResult, negex, zeroex, overflowex, coutex);
		assign ALUForward = AluResult;
		
		//Handling registers between steps
		//this step is between exec and wrback
		register #(.WIDTH(32)) aluResultInMem (AluResult, MemAluResult, 1'b1, 1'b0, clk);
		register #(.WIDTH(32)) PCEXtoMEMPC (PCEX, PCMEM, 1'b1, 1'b0, clk);	
		register #(.WIDTH(32)) ExDbtoMEMDb (exDb, memDb, 1'b1, 1'b0, clk);	
		register #(.WIDTH(5)) EXRDtoMEMRD (rdex, rdMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) WEMEXtoWENMEM (WriteEnEx, WriteEnMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) MWEXtoMWMEM (MemToRegEx, MemToRegMem, 1'b1, 1'b0, clk);
		//register #(.WIDTH(1)) PCREGEXtoPCREGMEM (PCtoREGEX, PCtoREGMEM, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) M2REXtoM2RMEM (MemWriteEx, MemWriteMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(3)) DSEXtoDSMEM (DataSizeEx, DataSizeMem, 1'b1, 1'b0, clk);
		
		//Handling WriteBack
		datamem dmm (MemAluResult, MemWriteMem, 1'b1, memDb, clk, DataSizeMem, memReadData);
		mux2_1 #(.WIDTH(32)) handleMemToReg (writeBackValueMem, MemAluResult, memReadData, MemToRegMem);
		//mux2_1 #(.WIDTH(32)) handlePCToReg(writeBackValueOverall, writeBackValueMem, PCMEM + 32'd4, PCtoREGMEM);
		
		assign WriteBackForward = writeBackValueMem;
		
		// FORWARDING
		forwarding forwardModule(.Aa_Reg(rs1), .Ab_Reg(rs2), .Aw_Ex(rdex), .RegWe_Ex(WriteEnEx), 
										 .Aw_Mem(rdMem), .RegWe_Mem(WriteEnMem), .ALUAForwardSel, .ALUBForwardSel);
endmodule 


module datapath_testbench();
	parameter ClockDelay = 10000;
		//main input logic 
	logic clk, rst;
	logic [31:0] PCs;
	
	//instruction parts
	logic [4:0] shamt;
	logic [4:0] rs1, rs2, rd;
	logic [11:0] imm12;
	logic [19:0] imm20;
	
	//flags
	logic Preshift, ALUSrc, RegWrite, Logical, MemToReg, MemWrite, PC_Sel;
	logic [1:0] ImmSize, ALUOut;
	logic [2:0] ALUOp, DataSize;

	//output logic
	logic [31:0] rs1_out;
	logic zeroex, negex, overflowex, coutex;
	
	datapath dp(.clk, .rst, .rd, .rs1, .rs2, .PCs, .imm12, .imm20, .shamt, .Preshift, .ALUSrc,
					.RegWrite, .Logical, .MemToReg, .MemWrite, .ImmSize, .ALUOut, .ALUOp, .DataSize, .PC_Sel, 
					.rs1_out, .zeroex, .negex, .overflowex, .coutex);
	
	initial begin // Set up the clock
		clk <= 0;
		forever #(ClockDelay/2) clk <= ~clk;
	end
	
	initial begin
		rst <= 0; MemWrite <= 0; RegWrite <= 0;
		@(posedge clk);
		// Test JAL: X1 = PC(4) + 4 = 8
		rd = 5'd1; rs1 = 5'd0; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 1; ImmSize <= 2'b11; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b010;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test ADDI: X2 = X1 + 4 = 12
		rd = 5'd2; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd4; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b010;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test STLI X3 = 1 since X1 < 10
		rd = 5'd3; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd10; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b011;
		ALUOut <= 2'b01; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test ANDI: X4 = X1 & 10 = 8
		rd = 5'd4; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd10; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b100;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test ORI: X5 = X1 | 10 = 10
		rd = 5'd5; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd10; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b101;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test XORI: X6 = X1 ^ 10 = 2
		rd = 5'd6; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd10; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b110;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test SLLI: X7 = X1 << 2 = 32
		rd = 5'd7; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd2;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b10; Preshift <= 0; ALUSrc <= 1; Logical <= 1; ALUOp <= 3'b001;
		ALUOut <= 2'b10; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test SRLI: X8 = X1 >> 3 = 1
		rd = 5'd8; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd3;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b10; Preshift <= 0; ALUSrc <= 1; Logical <= 1; ALUOp <= 3'b111;
		ALUOut <= 2'b10; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test SRAI: X9 = X1 >>> 3 = 1
		rd = 5'd9; rs1 = 5'd1; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd3;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b10; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b111;
		ALUOut <= 2'b10; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test ADD: X10 = X1 + X2 = 20
		rd = 5'd10; rs1 = 5'd1; rs2 = 5'd2; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 0; ALUOp <= 3'b010;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test SUB: X11 = X1 - X2 = -4
		rd = 5'd11; rs1 = 5'd1; rs2 = 5'd2; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 0; ALUOp <= 3'b011;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test SLL: X12 = X10 << X9 = 40
		rd = 5'd12; rs1 = 5'd10; rs2 = 5'd9; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 1; ALUOp <= 3'b001;
		ALUOut <= 2'b10; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test SLT: X13 = 1 if X10 < X11, so x13= 0
		rd = 5'd13; rs1 = 5'd10; rs2 = 5'd11; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 1; ALUOp <= 3'b011;
		ALUOut <= 2'b01; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test XOR: X14 = X9 ^ X8 = 0
		rd = 5'd14; rs1 = 5'd9; rs2 = 5'd8; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 1; ALUOp <= 3'b110;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test SRL: X15 = X12 >> X14 = 40
		rd = 5'd15; rs1 = 5'd12; rs2 = 5'd14; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 1; ALUOp <= 3'b111;
		ALUOut <= 2'b10; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test SRA: X16 = X12 >>> X6 = 10
		rd = 5'd16; rs1 = 5'd12; rs2 = 5'd6; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 0; ALUOp <= 3'b111;
		ALUOut <= 2'b10; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test OR: X17 = X15 | X16 = 42
		rd = 5'd17; rs1 = 5'd15; rs2 = 5'd16; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 1; ALUOp <= 3'b101;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);

		// Test OR: X18 = X15 & X16 = 8
		rd = 5'd18; rs1 = 5'd15; rs2 = 5'd16; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 0; ALUSrc <= 0; Logical <= 1; ALUOp <= 3'b100;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test SW: Mem[0+0] = X18 = 8
		rd = 5'd0; rs1 = 5'd14; rs2 = 5'd18; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 0; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b010;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 1; DataSize <= 3'b100; 
		@(posedge clk);
		
		// Test LW: X19 = Mem[0+0] = 8
		rd = 5'd19; rs1 = 5'd14; rs2 = 5'd0; PCs = 32'd4; imm20 = 20'd0; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b01; Preshift <= 0; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b010;
		ALUOut <= 2'b00; MemToReg <= 1; MemWrite <= 0; DataSize <= 3'b100; 
		@(posedge clk);
		
		// Test LUI: X20 = 1 << 12 = 4096
		rd = 5'd20; rs1 = 5'd0; rs2 = 5'd0; PCs = 32'd8; imm20 = 20'd1; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 0; ImmSize <= 2'b00; Preshift <= 1; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b000;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
		// Test AIUPC: X21 = (1 << 12) + PC(8) = 4104
		rd = 5'd21; rs1 = 5'd0; rs2 = 5'd0; PCs = 32'd8; imm20 = 20'd1; imm12 = 12'd0; shamt = 5'd0;
		RegWrite <= 1; PC_Sel <= 1; ImmSize <= 2'b00; Preshift <= 1; ALUSrc <= 1; Logical <= 0; ALUOp <= 3'b010;
		ALUOut <= 2'b00; MemToReg <= 0; MemWrite <= 0; DataSize <= 0; 
		@(posedge clk);
		
	end



endmodule
