//This is instrmem or also known as instruction decode. 
//
`timescale 1ps/1ps
module instrddecode(clk, instr, RegWrite, PCSel, ImmSize, Preshift, ALUSrc, Logical, ALUOp, ALUOut, MemToReg,
					MemWrite, DataSize, JType, Btype, UnConDBr, BrTaken, zero, neg, overflow, instrType);

	//input 
	input logic clk, zero, neg, overflow;
	input logic [31:0] instr;
	
	//output
	output logic RegWrite, PCSel, Preshift, ALUSrc, Logical, MemToReg, MemWrite, JType, UnConDBr;
	output logic [1:0] BrTaken, Btype;
	output logic [1:0] ImmSize, ALUOut;
	output logic [2:0] ALUOp, DataSize, instrType;
	/*instrtype is described as below:
			000 = R type
			001 = I type
			010 = S type
			011 = B type
			100 = U type
			101 = J type
	*/
	
	
	//internal logic
	//[opcode, funct3, (imm[11:5] or imm[12|10:5])]
	logic [16:0] encodeInstr;
	assign encodeInstr = {instr[6:0], instr[14:12], instr[31:25]};
	
	//opcode and type of instr handling
	parameter LUI_ih = 17'b0110111??????????, AUIPC_ih = 17'b0010111??????????, JAL_ih  = 17'b1101111??????????, 
				JALR_ih = 17'b1100111000???????, BEQ_ih   = 17'b1100011000???????, BNE_ih  = 17'b1100011001???????, 
				BLT_ih  = 17'b1100011100???????, BGE_ih   = 17'b1100011101???????, LB_ih   = 17'b0000011000???????, 
				LH_ih   = 17'b0000011001???????, LW_ih    = 17'b0000011010???????, SB_ih   = 17'b0100011000???????, 
				SH_ih   = 17'b0100011001???????, SW_ih    = 17'b0100011010???????, ADDI_ih = 17'b0010011000???????, 
				SLTI_ih = 17'b0010011010???????, XORI_ih  = 17'b0010011100???????, ORI_ih  = 17'b0010011110???????, 
				ANDI_ih = 17'b0010011111???????, SLLI_ih  = 17'b00100110010000000, SRLI_ih = 17'b00100111010000000, 
				SRAI_ih = 17'b00100111010100000, ADD_ih   = 17'b01100110000000000, SUB_ih  = 17'b01100110000100000, 
				SLL_ih  = 17'b01100110010000000, SLT_ih   = 17'b01100110100000000, XOR_ih  = 17'b01100111000000000, 
				SRL_ih  = 17'b01100111010000000, SRA_ih   = 17'b01100111010100000, OR_ih   = 17'b01100111100000000, 
				AND_ih  = 17'b01100111110000000;
	
	always_comb begin
		Btype = 2'b00;
		casez(encodeInstr)
			LUI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b00;
				Preshift = 1'b1;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b000;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b100;
			end
			AUIPC_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b1;
				ImmSize  = 2'b00;
				Preshift = 1'b1;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b100;
			end
			JAL_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b1;
				ImmSize  = 2'b11;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'b0;
				UnConDBr = 1'b1;
				BrTaken  = 2'b01;
				instrType = 3'b101;
			end
			JALR_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b1;
				ImmSize  = 2'b11;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'b1;
				UnConDBr = 1'b1;
				BrTaken  = 2'b01;
				instrType = 3'b001;
			end
			BEQ_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'bx;
				MemToReg = 1'bx;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				Btype 	= 2'b00;
				UnConDBr = 1'b0;
				BrTaken  = 2'b10;
				instrType = 3'b011;
			end
			BNE_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'bx;
				MemToReg = 1'bx;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				Btype 	= 2'b01;
				UnConDBr = 1'b0;
				BrTaken  = 2'b10;
				instrType = 3'b011;
			end
			BLT_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'bx;
				MemToReg = 1'bx;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				Btype 	= 2'b10;
				UnConDBr = 1'b0;
				BrTaken  = 2'b10;
				instrType = 3'b011;
			end
			BGE_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'bx;
				MemToReg = 1'bx;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				Btype 	= 2'b11;
				UnConDBr = 1'b0;
				BrTaken  = 2'b10;
				instrType = 3'b011;
			end
			LB_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b1;
				MemWrite = 1'b0;
				DataSize = 3'b001;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			LH_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b1;
				MemWrite = 1'b0;
				DataSize = 3'b010;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			LW_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b1;
				MemWrite = 1'b0;
				DataSize = 3'b100;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			SB_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'bx;
				MemWrite = 1'b1;
				DataSize = 3'b001;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SH_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'bx;
				MemWrite = 1'b1;
				DataSize = 3'b010;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SW_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'bx;
				MemWrite = 1'b1;
				DataSize = 3'b100;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			ADDI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			SLTI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'b01;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			XORI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b110;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			ORI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b101;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			ANDI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b01;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b100;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b001;
			end
			SLLI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b10;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'b1;
				ALUOp    = 3'b001;
				ALUOut   = 2'b10;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SRLI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b10;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'b1;
				ALUOp    = 3'b111;
				ALUOut   = 2'b10;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SRAI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'b10;
				Preshift = 1'b0;
				ALUSrc   = 1'b1;
				Logical  = 1'b0;
				ALUOp    = 3'b111;
				ALUOut   = 2'b10;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			ADD_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SUB_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SLL_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'b1;
				ALUOp    = 3'b001;
				ALUOut   = 2'b10;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SLT_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b011;
				ALUOut   = 2'b01;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			XOR_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b110;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SRL_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'b1;
				ALUOp    = 3'b111;
				ALUOut   = 2'b10;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			SRA_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'b0;
				ALUOp    = 3'b111;
				ALUOut   = 2'b10;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			OR_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b101;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
			AND_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'b0;
				Logical  = 1'bx;
				ALUOp    = 3'b100;
				ALUOut   = 2'b00;
				MemToReg = 1'b0;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'bx;
				UnConDBr = 1'bx;
				BrTaken  = 2'b00;
				instrType = 3'b010;
			end
		endcase
	end
endmodule 


module instrddecode_testbench();

	//input 
	logic clk, zero, neg, overflow;
	logic [31:0] instr;
	
	//output
	logic RegWrite, PCSel, Preshift, ALUSrc, Logical, MemToReg, MemWrite, JType, UnConDBr;
	logic [1:0] ImmSize, ALUOut, BrTaken, Btype;
	logic [2:0] ALUOp, DataSize, instrType;

	instrddecode dut(.clk, .instr, .RegWrite, .PCSel, .ImmSize, .Preshift, .ALUSrc, .Logical, .ALUOp, .ALUOut, .MemToReg,
					.MemWrite, .DataSize, .JType, .Btype, .UnConDBr, .BrTaken, .zero, .neg, .overflow, .instrType);
					
	initial begin
	
	zero = 0; neg = 0; overflow = 0; instr = 0; #10;
	instr = 32'b000000000000_00000_000_00001_0010011; #10;
	instr = 32'b000000000001_00001_000_00010_0010011; #10;
	instr = 32'b000000000001_00010_000_00011_0010011; #10;
	end
	
endmodule
