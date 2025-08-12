//This is instrmem or also known as instruction decode. 
//

module instrmem(clk, instr, RegWrite, PCSel, PCToReg, ImmSize, Preshift, ALUSrc, Logical, ALUOp, ALUOut, MemToReg,
					MemWrite, DataSize, JType, UnConDBr, BrTaken, zero, neg, overflow);

	//input 
	input logic clk, zero, neg, overflow;
	input [31:0] logic instr;
	
	//output
	output logic RegWrite, PCSel, PCToReg, Preshift, ALUSrc, Logical, MemToReg, MemWrite, JType, UnConDBr, BrTaken;
	output [1:0] logic ImmSize, ALUOut;
	output [2:0] logic ALUOp, DataSize;
	
	//internal logic
	//[opcode, funct3, (imm[11:5] or imm[12|10:5])]
	logic [16:0] encodeInstr = {instr[6:0], instr[14:12], instr[31:25]};
	
	//opcode and type of instr handling
	parameter LUI_ih = 17'b0110111xxxxxxxxxx, AUIPC_ih = 17'b0010111xxxxxxxxxx, JAL_ih  = 17'b1101111xxxxxxxxxx, 
				JALR_ih = 17'b1100111000xxxxxxx, BEQ_ih   = 17'b1100011000xxxxxxx, BNE_ih  = 17'b1100011001xxxxxxx, 
				BLT_ih  = 17'b1100011100xxxxxxx, BGE_ih   = 17'b1100011101xxxxxxx, LB_ih   = 17'b0000011000xxxxxxx, 
				LH_ih   = 17'b0000011001xxxxxxx, LW_ih    = 17'b0000011010xxxxxxx, SB_ih   = 17'b0100011000xxxxxxx, 
				SH_ih   = 17'b0100011001xxxxxxx, SW_ih    = 17'b0100011010xxxxxxx, ADDI_ih = 17'b0010011000xxxxxxx, 
				SLTI_ih = 17'b0010011010xxxxxxx, XORI_ih  = 17'b0010011100xxxxxxx, ORI_ih  = 17'b0010011110xxxxxxx, 
				ANDI_ih = 17'b0010011111xxxxxxx, SLLI_ih  = 17'b00100110010000000, SRLI_ih = 17'b00100111010000000, 
				SRAI_ih = 17'b00100111010100000, ADD_ih   = 17'b01100110000000000, SUB_ih  = 17'b01100110000100000, 
				SLL_ih  = 17'b01100110010000000, SLT_ih   = 17'b01100110100000000, XOR_ih  = 17'b01100111000000000, 
				SRL_ih  = 17'b01100111010000000, SRA_ih   = 17'b01100111010100000, OR_ih   = 17'b01100111100000000, 
				AND_ih  = 17'b01100111110000000;
	
	always @(posedge clk) begin
		case(encodeInstr)
			LUI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			AUIPC_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b1;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			JAL_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'bx;
				PCToReg  = 1'b1;
				ImmSize  = 2'bx;
				Preshift = 1'bx;
				ALUSrc   = 1'bx;
				Logical  = 1'bx;
				ALUOp    = 3'bx;
				ALUOut   = 2'bx;
				MemToReg = 1'bx;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'b0;
				UnConDBr = 1'b1;
				BrTaken  = 1'b1;
			end
			JALR_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b1;
				ImmSize  = 2'b01;
				Preshift = 1'b1;
				ALUSrc   = 1'b1;
				Logical  = 1'bx;
				ALUOp    = 3'b010;
				ALUOut   = 2'b00;
				MemToReg = 1'bx;
				MemWrite = 1'b0;
				DataSize = 3'bx;
				JType    = 1'b1;
				UnConDBr = 1'b1;
				BrTaken  = 1'b0;
			end
			BEQ_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				UnConDBr = 1'bx;
				BrTaken  = zero;
			end
			BNE_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				UnConDBr = 1'bx;
				BrTaken  = !zero;
			end
			BLT_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				UnConDBr = 1'bx;
				BrTaken  = neg^overflow;
			end
			BGE_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				UnConDBr = 1'bx;
				BrTaken  = !(neg^overflow);
			end
			LB_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			LH_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			LW_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SB_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				BrTaken  = 1'b0;
			end
			SH_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				BrTaken  = 0;
			end
			SW_ih: begin
				RegWrite = 1'b0;
				PCSel    = 1'b0;
				PCToReg  = 1'bx;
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
				BrTaken  = 1'b0;
			end
			ADDI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SLTI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			XORI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			ORI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			ANDI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SLLI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SRLI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SRAI_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			ADD_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SUB_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SLL_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SLT_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			XOR_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SRL_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			SRA_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			OR_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
			AND_ih: begin
				RegWrite = 1'b1;
				PCSel    = 1'b0;
				PCToReg  = 1'b0;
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
				BrTaken  = 1'b0;
			end
		endcase
	end
endmodule 