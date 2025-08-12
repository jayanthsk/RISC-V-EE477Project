module forwarding(Aa_Reg, Ab_Reg, Aw_Ex, RegWe_Ex, Aw_Mem, RegWe_Mem, ALUAForwardSel, ALUBForwardSel);

	input logic [4:0] Aa_Reg, Ab_Reg, Aw_Ex, Aw_Mem;
	input logic RegWe_Ex, RegWe_Mem;
	output logic [1:0] ALUAForwardSel, ALUBForwardSel;

	// if registers we're using is equal to Aw(and RegWE is true) in next stage, then forward the reg values
	// datapath should output which reg writing to for ex and mem stage
		
	
	always_comb begin
		// ALUAForwardSel = 2'b00 --> use value in register, no forwarding
		// ALUAForwardSel = 2'b01 --> Forward register value from Execute 
		// ALUAForwardSel = 2'b10 --> Forward register value from Write Back		
		
		// ALUBForwardSel = 2'b00 --> use value in register, no forwarding
		// ALUBForwardSel = 2'b01 --> Forward register value from Execute 
		// ALUBForwardSel = 2'b10 --> Forward register value from Write Back
		
		ALUAForwardSel = 2'b00;
		ALUBForwardSel = 2'b00;
		if (Aa_Reg != 0) begin
			if(Aa_Reg == Aw_Ex && RegWe_Ex == 1) // forward from execute
				ALUAForwardSel = 2'b01;
			
			else if(Aa_Reg == Aw_Mem && RegWe_Mem == 1) // forward from data mem
				ALUAForwardSel = 2'b10;
		end
		 
		if (Ab_Reg != 0) begin
			if(Ab_Reg == Aw_Ex && RegWe_Ex == 1) // forward from execute
				ALUBForwardSel = 2'b01;

			else if(Ab_Reg == Aw_Mem && RegWe_Mem == 1) // forward from data mem
				ALUBForwardSel = 2'b10;
		end 
	end
	
endmodule

