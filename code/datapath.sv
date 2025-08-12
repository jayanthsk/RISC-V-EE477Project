module datapath(clk, rst, rd, rs1, rs2, PCs, imm12, imm20, shamt, PCToReg, Preshift, ALUSrc,
					RegWrite, Logical, MemToReg, MemWrite, ImmSize, ALUOut, ALUOp, DataSize, PC_Sel, 
					ALUResult);
		
		//main input logic 
		input logic clk, rst;
		input logic [31:0] PCs;
		
		//instruction parts
		input logic [4:0] shamt;
		input logic [4:0] rs1, rs2, rd;
		input logic [11:0] imm12;
		input logic [19:0] imm20;
		
		//flags
		input logic PCToReg, Preshift, ALUSrc, RegWrite, Logical, MemToReg, MemWrite, PC_Sel;
		input logic [1:0] ImmSize, ALUOut;
		input logic [2:0] ALUOp, DataSize;

		//output logic
		output logic [31:0] ALUResult;
		
		//regfile logic
		logic [31:0] Da, Db, A, B, imm20ex, imm12ex, shamtex, immsizeout, isopreshiftin, isoout;
		
		//exec logic
		logic [31:0] exA, exB, AluResult, PCEX;
		logic zeroex, negex, overflowex, coutex, WriteEnEx, LogicalEx, MemToRegEx, MemWriteEx, PCtoREGEX;
		logic [2:0] ALUOpEx, DataSizeEx;
		logic [1:0] ALUOutEx;
		logic [4:0] rdex;
		
		//mem logic
		logic [31:0] MemAluResult, memB, memReadData, writeBackValueMem, writeBackValueOverall, PCMEM;
		logic WriteEnMem, MemToRegMem, MemWriteMem, PCtoREGMEM;
		logic [2:0] DataSizeMem;
		logic [4:0] rdMem;
		
		//handling regfile stuff
		regfile rf(.ReadData1(Da), .ReadData2(Db), .WriteData(writeBackValueOverall), 
					 .ReadRegister1(rs1), .ReadRegister2(rs2), .WriteRegister(rdMem),
					 .RegWrite(WriteEnMem), .clk);
				//handling sel for A
		mux2_1 #(.WIDTH(32)) handlingPCsel (.out(A), .i0(Da), .i1(PCs[31:0]), .sel(PC_Sel));
		
				//handling sel for B
		zeroExtend #(.WIDTH(20)) zex20 (.in(imm20), .out(imm20ex));
		signExtend #(.N(12)) sex12 (imm12, imm12ex);
		zeroExtend #(.WIDTH(5)) zex5 (.in(shamt), .out(shamtex));
		mux4_1 #(.WIDTH(32)) handlingImmsize (immsizeout, imm20ex, imm12ex, shamtex, 32'b0, ImmSize);
		shifter	shiftpreHandling (immsizeout, 1'b0, 5'b01100, 1'b1, isopreshiftin);
		mux2_1 #(.WIDTH(32)) handlingpreshift (isoout, immsizeout, isopreshiftin, Preshift);
		mux2_1 #(.WIDTH(32)) handlingALUSRC (B, Db, isoout, ALUSrc);
		
		//handling registers between steps
		//this step is between IF/Reg to exec
		register #(.WIDTH(32)) AtoEXA (A, exA, 1'b1, 1'b0, clk);
		register #(.WIDTH(32)) BtoEXB (B, exB, 1'b1, 1'b0, clk);	
		register #(.WIDTH(32)) PCtoEXPC (PCs[31:0], PCEX, 1'b1, 1'b0, clk);	
		register #(.WIDTH(5)) rdToEXRD (rd, rdex, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) WENtoWENEX (RegWrite, WriteEnEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) LOGtoLOGEX (Logical, LogicalEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) MWtoMWEX (MemToReg, MemToRegEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) PCRegtoPCRegex (PCToReg, PCtoREGEX, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) M2RtoM2REX (MemWrite, MemWriteEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(2)) ALUtoALUOEX (ALUOut, ALUOutEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(3)) ALUOtoALUOpEX (ALUOp, ALUOpEx, 1'b1, 1'b0, clk);
		register #(.WIDTH(3)) DStoDSEX (DataSize, DataSizeEx, 1'b1, 1'b0, clk);
		
		//Handling EX
		alu ALUPLUSSHIFT(exA, exB, ALUOpEx, ALUOutEx, LogicalEx, AluResult, negex, zeroex, overflowex, coutex);
		
		//Handling registers between steps
		//this step is between exec and wrback
		register #(.WIDTH(32)) aluResultInMem (AluResult, MemAluResult, 1'b1, 1'b0, clk);
		register #(.WIDTH(32)) PCEXtoMEMPC (PCEX, PCMEM, 1'b1, 1'b0, clk);	
		register #(.WIDTH(32)) EXBtoMEMB (exB, memB, 1'b1, 1'b0, clk);
		register #(.WIDTH(5)) EXRDtoMEMRD (rdex, rdMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) WEMEXtoWENMEM (WriteEnEx, WriteEnMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) MWEXtoMWMEM (MemToRegEx, MemToRegMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) PCREGEXtoPCREGMEM (PCtoREGEX, PCtoREGMEM, 1'b1, 1'b0, clk);
		register #(.WIDTH(1)) M2REXtoM2RMEM (MemWriteEx, MemWriteMem, 1'b1, 1'b0, clk);
		register #(.WIDTH(3)) DSEXtoDSMEM (DataSizeEx, DataSizeMem, 1'b1, 1'b0, clk);
		
		//Handling WriteBack
		datamem dmm (MemAluResult, MemWriteMem, 1'b1, memB, clk, DataSizeMem, memReadData);
		mux2_1 #(.WIDTH(32)) (writeBackValueMem, MemAluResult, memReadData, MemToRegMem);
		mux2_1 #(.WIDTH(32)) (writeBackValueOverall, writeBackValueMem, PCMEM + 32'd4, PCtoREGMEM);
		
endmodule 