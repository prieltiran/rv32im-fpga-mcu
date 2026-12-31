--============================================================================
-- Copyright 2026 Hananya Ribo 
-- Advanced CPU architecture and Hardware Accelerators Lab 361-1-4693 BGU
-- Control-Unit module
--============================================================================ 
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_SIGNED.ALL;
USE work.const_package.all;


ENTITY control IS
  PORT( 
		--Inputs
		clk_i  			: IN STD_LOGIC;
		rst_i  			: IN STD_LOGIC;
		intr_i 			: IN STD_LOGIC;
		instruction_i 		: IN 	STD_LOGIC_VECTOR(31 DOWNTO 0);
		DIVbusy_i 		: IN 	STD_LOGIC;  -- Indicates that the divider is still working
		--Outputs
		RegDst_ctrl_o 		: OUT 	STD_LOGIC;
		ALUSrc_ctrl_o 		: OUT 	STD_LOGIC;
		MemtoReg_ctrl_o 	: OUT 	STD_LOGIC;
		RegWrite_ctrl_o 	: OUT 	STD_LOGIC;
		MemRead_ctrl_o 		: OUT 	STD_LOGIC;
		MemWrite_ctrl_o	 	: OUT 	STD_LOGIC;
		Branch_ctrl_o 		: OUT 	STD_LOGIC;
		Jal_ctrl_o 		: OUT 	STD_LOGIC;
		Jalr_ctrl_o 		: OUT 	STD_LOGIC;
		Mul_ctrl_o              : OUT 	STD_LOGIC;
		DIVctrl_o      		: OUT 	STD_LOGIC;  -- '1' for division/remainder instructions
		PChold_o       		: OUT 	STD_LOGIC;  -- Holds the PC while division is running
		WBSrc1_ctrl_o 		: OUT 	STD_LOGIC_VECTOR(1 DOWNTO 0);
		WBSrc0_ctrl_o  		: OUT 	STD_LOGIC;  
		UpperIm_ctrl_o		: OUT 	STD_LOGIC_VECTOR(1 DOWNTO 0);
		inta_o             	: OUT STD_LOGIC;
		IntCycle1_ctrl_o	: OUT STD_LOGIC;
		IntCycle2_ctrl_o   	: OUT STD_LOGIC;
		Reti_ctrl_o        	: OUT STD_LOGIC;
		ALUOp_ctrl_o	 	: OUT 	STD_LOGIC_VECTOR(4 DOWNTO 0)
	);
END control;


ARCHITECTURE behavior OF control IS

	SIGNAL	Rtype_w, Itype_w, Stype_w, SBtype_w, Utype_w, UJtype_w 					        : STD_LOGIC;
	SIGNAL	lb_w, lh_w, lw_w, lbu_w, lhu_w, lwu_w, ld_w, sb_w, sh_w, sw_w, st_w			        : STD_LOGIC;
	SIGNAL	beq_w, bne_w, blt_w, bge_w, bltu_w, bgeu_w, branch_w, jal_w, jalr_w 			        : STD_LOGIC;
	SIGNAL	add_w, addi_w, and_w, andi_w, or_w, ori_w, sll_w, slli_w, sra_w, srai_w			        : STD_LOGIC;
	SIGNAL	srl_w, srli_w, sub_w, xor_w, xori_w, auipc_w, lui_w, slt_w, slti_w, sltu_w, sltiu_w, mul_w	: STD_LOGIC;
	SIGNAL  div_w, divu_w, rem_w, remu_w, div_instr_w 							: STD_LOGIC; -- Signals used to detect the division and remainder instructions
	SIGNAL  opc_w 												: STD_LOGIC_VECTOR(6 DOWNTO 0);
	SIGNAL  reti_w 												: STD_LOGIC;	
	-- Interrupt FSM: NORMAL(normal instruction execution), INT_ACK(INTA is driven low to generate its falling edge), INT_CYCLE1(TYPE is transferred on the Data Bus), INT_CYCLE2(interrupt vector is read and ISR entry is performed)    
	TYPE int_state_t IS (NORMAL, INT_ACK, INT_CYCLE1, INT_CYCLE2); 	
	SIGNAL int_state_q 											: int_state_t;
	SIGNAL int_state_d 											: int_state_t;	
	SIGNAL normal_exec_w 											: STD_LOGIC;
    	SIGNAL int_cycle1_w 											: STD_LOGIC;
    	SIGNAL int_cycle2_w 											: STD_LOGIC;
    	SIGNAL div_seen_busy_q 											: STD_LOGIC; -- Used to distinguish the beginning of a DIV instruction from the cycle in which a multicycle DIV operation has completed
							        

BEGIN           
	opc_w 		<=	instruction_i(6 DOWNTO 0);
	-- Code to generate control signals using opcode bits
	Rtype_w		<=  	'1'	WHEN	opc_w = RTYPE_OPC  					ELSE '0';
	Itype_w		<=  	'1'	WHEN	(opc_w = ITYPE_OPC) or (ld_w = '1') or (jalr_w = '1') 	ELSE '0';
	Stype_w 	<=  	'1'	WHEN	opc_w = STYPE_OPC  					ELSE '0';
	SBtype_w 	<=  	'1'	WHEN	opc_w = SBTYPE_OPC 					ELSE '0';
	Utype_w 	<=  	'1'	WHEN	((opc_w and UTYPE_OPC) = UTYPE_OPC)  			ELSE '0';
	UJtype_w 	<=  	'1'	WHEN	opc_w = UJTYPE_OPC 					ELSE '0';
	lb_w		<=  	'1'	WHEN	(instruction_i and INST_LB_MASK) = INST_LB		ELSE 	'0';	--lb		
	lh_w		<=	'1'	WHEN	(instruction_i and INST_LH_MASK) = INST_LH		ELSE 	'0';	--lh
	lw_w		<=	'1'	WHEN	(instruction_i and INST_LW_MASK) = INST_LW		ELSE 	'0';	--lw
	lbu_w		<=	'1'	WHEN	(instruction_i and INST_LBU_MASK) = INST_LBU		ELSE	'0';	--lbu
	lhu_w		<=	'1'	WHEN	(instruction_i and INST_LHU_MASK) = INST_LHU		ELSE	'0';	--lhu
	lwu_w		<=	'1'	WHEN	(instruction_i and INST_LWU_MASK) = INST_LWU		ELSE	'0';	--lwu
	ld_w 		<=	'1' 	WHEN 	 lb_w or lh_w or lw_w or lbu_w or lhu_w or lwu_w 	ELSE	'0';	--Load      											
	sb_w		<=	'1'	WHEN	(instruction_i and INST_SB_MASK) = INST_SB		ELSE	'0';	--sb
	sh_w		<=	'1'	WHEN	(instruction_i and INST_SH_MASK) = INST_SH		ELSE	'0';	--sh
	sw_w		<=	'1'	WHEN	(instruction_i and INST_SW_MASK) = INST_SW		ELSE	'0';	--sw																																						               
	st_w		<=	'1'	WHEN	sb_w or sh_w or sw_w					ELSE	'0';	--Store   												
	beq_w		<=	'1'	WHEN	(instruction_i and INST_BEQ_MASK) = INST_BEQ		ELSE	'0';	--beq												
	bne_w		<=	'1'	WHEN	(instruction_i and INST_BNE_MASK) = INST_BNE		ELSE	'0';	--bne
	blt_w		<=	'1'	WHEN	(instruction_i and INST_BLT_MASK) = INST_BLT		ELSE	'0';	--blt
	bge_w		<=	'1'	WHEN	(instruction_i and INST_BGE_MASK) = INST_BGE		ELSE	'0';	--bge
	bltu_w		<=	'1'	WHEN	(instruction_i and INST_BLTU_MASK) = INST_BLTU		ELSE	'0';	--bltu
	bgeu_w		<=	'1'	WHEN	(instruction_i and INST_BGEU_MASK) = INST_BGEU		ELSE	'0';	--bgeu
	branch_w	<=	'1'	WHEN	beq_w or bne_w or blt_w or bge_w or bltu_w or bgeu_w	ELSE	'0';	--Branch     																									
	jal_w		<=	'1'	WHEN	(instruction_i and INST_JAL_MASK) = INST_JAL		ELSE 	'0';	--jal	
	jalr_w		<=	'1'	WHEN	(instruction_i and INST_JALR_MASK) = INST_JALR		ELSE 	'0';
	add_w		<=	'1' 	WHEN	(instruction_i and INST_ADD_MASK) = INST_ADD		ELSE	'0';	--add	
	addi_w		<=	'1' 	WHEN	(instruction_i and INST_ADDI_MASK) = INST_ADDI		ELSE	'0';	--addi
	auipc_w		<=	'1' 	WHEN	(instruction_i and INST_AUIPC_MASK) = INST_AUIPC	ELSE	'0';	--auipc
	lui_w		<=	'1' 	WHEN	(instruction_i and INST_LUI_MASK) = INST_LUI		ELSE	'0';	--lui
	and_w		<=	'1' 	WHEN	(instruction_i and INST_AND_MASK) = INST_AND		ELSE	'0';	--and
	andi_w		<=	'1' 	WHEN	(instruction_i and INST_ANDI_MASK) = INST_ANDI		ELSE	'0';	--andi
	or_w		<=	'1' 	WHEN	(instruction_i and INST_OR_MASK) = INST_OR		ELSE	'0';	--or
	ori_w		<=	'1' 	WHEN	(instruction_i and INST_ORI_MASK) = INST_ORI		ELSE	'0';	--ori
	sll_w		<=	'1' 	WHEN	(instruction_i and INST_SLL_MASK) = INST_SLL		ELSE	'0';	--sll
	slli_w 		<=	'1' 	WHEN	(instruction_i and INST_SLLI_MASK) = INST_SLLI		ELSE	'0';	--slli
	sra_w 		<=	'1' 	WHEN	(instruction_i and INST_SRA_MASK) = INST_SRA		ELSE	'0';	-- sra
	srai_w 		<=	'1' 	WHEN	(instruction_i and INST_SRAI_MASK) = INST_SRAI		ELSE	'0';	-- srai
	srl_w 		<=	'1' 	WHEN	(instruction_i and INST_SRL_MASK) = INST_SRL		ELSE	'0';	-- srl
	srli_w 		<=	'1' 	WHEN	(instruction_i and INST_SRLI_MASK) = INST_SRLI		ELSE	'0';	-- srli
	sub_w 		<=	'1' 	WHEN	(instruction_i and INST_SUB_MASK) = INST_SUB		ELSE	'0';	-- sub
	xor_w 		<=	'1' 	WHEN	(instruction_i and INST_XOR_MASK) = INST_XOR		ELSE	'0';	-- xor
	xori_w 		<=	'1' 	WHEN	(instruction_i and INST_XORI_MASK) = INST_XORI		ELSE	'0';	-- xori
	slt_w 		<=	'1' 	WHEN	(instruction_i and INST_SLT_MASK) = INST_SLT		ELSE	'0';	-- slt
	slti_w 		<=	'1' 	WHEN	(instruction_i and INST_SLTI_MASK) = INST_SLTI		ELSE	'0';	-- slti
	sltu_w 		<=	'1' 	WHEN	(instruction_i and INST_SLTU_MASK) = INST_SLTU		ELSE	'0';	-- sltu
	sltiu_w 	<=	'1' 	WHEN	(instruction_i and INST_SLTIU_MASK) = INST_SLTIU	ELSE	'0';	-- sltiu
	mul_w           <=      '1'     WHEN    (instruction_i and INST_MUL_MASK) = INST_MUL            ELSE    '0';    -- mul
	div_w 		<= 	'1'     WHEN 	(instruction_i and INST_DIV_MASK) = INST_DIV 		ELSE 	'0';  	-- div
	divu_w 		<= 	'1' 	WHEN 	(instruction_i and INST_DIVU_MASK) = INST_DIVU 		ELSE 	'0'; 	-- divu
	rem_w 		<= 	'1'	WHEN 	(instruction_i and INST_REM_MASK) = INST_REM 		ELSE 	'0';  	-- rem
	remu_w 		<= 	'1'	WHEN 	(instruction_i and INST_REMU_MASK) = INST_REMU		ELSE 	'0'; 	-- remu

	div_instr_w 	<= 	div_w OR divu_w OR rem_w OR remu_w;
	-- Detect return from interrupt: jalr zero, 0(tp)
	reti_w <= '1' when (jalr_w = '1') and (instruction_i(11 downto 7) = "00000") and (instruction_i(19 downto 15) = "00100") and (instruction_i(31 downto 20) = X"000") else '0';

	-- DIV instruction entered (multicycle execution) This prevents an interrupt from being accepted in the first cycle of a new DIV instruction
	process(clk_i, rst_i)
   	 begin
        	if rst_i = '1' then
            		div_seen_busy_q <= '0';
        	elsif rising_edge(clk_i) then
            		if div_instr_w = '0' then
                		div_seen_busy_q <= '0';
            		elsif DIVbusy_i = '1' then
                		div_seen_busy_q <= '1';
            		end if;
        	end if;
    	end process;

	-- Interrupt FSM State Register
	process(clk_i, rst_i)
    	begin
        	if rst_i = '1' then
            		int_state_q <= NORMAL;
        	elsif rising_edge(clk_i) then
            		int_state_q <= int_state_d;
        	end if;
    	end process;

	-- Interrupt FSM Next State Logic
	process(int_state_q,intr_i, DIVbusy_i, div_instr_w,div_seen_busy_q)
	begin
	int_state_d <= int_state_q;
	case int_state_q is
		when NORMAL =>
                if (intr_i = '1') AND (DIVbusy_i = '0') AND ((div_instr_w = '0') OR (div_seen_busy_q = '1')) then
        		int_state_d <= INT_ACK;

    		end if;
            	-- Generate the falling edge of INTA
            	when INT_ACK =>
                int_state_d <= INT_CYCLE1;
		-- Interrupt service Cycle 1
		when INT_CYCLE1 =>
                int_state_d <= INT_CYCLE2;
		-- Interrupt service Cycle 2
		when INT_CYCLE2 =>
                int_state_d <= NORMAL;
            	when others =>
                int_state_d <= NORMAL;
        end case;
    	end process;

	-- Interrupt State Decode
	normal_exec_w <= '1' WHEN int_state_q = NORMAL     ELSE '0';
    	int_cycle1_w  <= '1' WHEN int_state_q = INT_CYCLE1 ELSE '0';
    	int_cycle2_w  <= '1' WHEN int_state_q = INT_CYCLE2 ELSE '0';

	-- INTA
	inta_o <= '0' WHEN int_state_q = INT_ACK ELSE '1';	


	
	
	
	RegWrite_ctrl_o 	<=  (Rtype_w or Itype_w or Utype_w or UJtype_w) AND (NOT DIVbusy_i) AND normal_exec_w;  -- Prevents write back while the divider is still working 
	MemtoReg_ctrl_o 	<=  ld_w AND normal_exec_w;
	MemWrite_ctrl_o 	<=  st_w AND normal_exec_w; 
	 -- During Cycle 2 the DTCM must be read at the saved TYPE address, the address mux will be implemented in the CPU core
	MemRead_ctrl_o 		<=  ld_w WHEN normal_exec_w = '1'  ELSE '1'
        				 WHEN int_cycle2_w =  '1'  ELSE '0';  
	Branch_ctrl_o     	<=  branch_w AND normal_exec_w; 
	Jal_ctrl_o		<=  jal_w AND normal_exec_w; 
	Jalr_ctrl_o		<=  jalr_w AND normal_exec_w; 
	Mul_ctrl_o              <=  mul_w AND normal_exec_w; 
	DIVctrl_o 		<=  div_instr_w AND normal_exec_w;   -- Activates the divider accelerator
	PChold_o 		<=  DIVbusy_i WHEN int_state_q = NORMAL 				 ELSE 
        			    '1'       WHEN (int_state_q = INT_ACK) OR (int_state_q = INT_CYCLE1) ELSE '0';

	WBSrc1_ctrl_o 		<= "10" WHEN  (normal_exec_w = '1' AND mul_w = '1')   		     ELSE
                 	 	   "01" WHEN (normal_exec_w = '1' AND (div_w = '1' OR divu_w = '1')) ELSE
                 	           "00";
	WBSrc0_ctrl_o 		<= '0'	WHEN (normal_exec_w = '1' AND (mul_w = '1' or div_w = '1' or divu_w = '1' or rem_w = '1' OR remu_w = '1')) ELSE '1';
	RegDst_ctrl_o		<=  (jal_w or jalr_w) AND normal_exec_w;
	ALUSrc_ctrl_o  		<=  (Itype_w or Stype_w or Utype_w or UJtype_w) AND normal_exec_w;
	UpperIm_ctrl_o		<= "01" WHEN (normal_exec_w = '1' AND auipc_w = '1') 		ELSE
				   "10" WHEN (normal_exec_w = '1' AND lui_w = '1')		ELSE
				   "00";
	Reti_ctrl_o 		<= reti_w AND normal_exec_w ;
	IntCycle1_ctrl_o 	<= int_cycle1_w;
    	IntCycle2_ctrl_o 	<= int_cycle2_w;

		  						      		
	ALUOp_ctrl_o <= ALU_ADD 		when ((normal_exec_w = '1') and ((add_w = '1') or (addi_w = '1') or (auipc_w = '1') or (lui_w = '1') or (jal_w = '1') or (jalr_w = '1') or (ld_w = '1') or (st_w = '1'))) else
                	ALU_AND 		when ((normal_exec_w = '1') and ((and_w = '1') or (andi_w = '1'))) 	else
           		ALU_OR  		when ((normal_exec_w = '1') and ((or_w = '1') or (ori_w = '1')))   	else
                	ALU_SHIFTL 		when ((normal_exec_w = '1') and ((sll_w = '1') or (slli_w = '1'))) 	else
                	ALU_SHIFTR_ARITH 	when ((normal_exec_w = '1') and ((sra_w = '1') or (srai_w = '1'))) 	else
                	ALU_SHIFTR 		when ((normal_exec_w = '1') and ((srl_w = '1') or (srli_w = '1'))) 	else
                	ALU_SUB 		when ((normal_exec_w = '1') and (sub_w = '1')) 				else
                	ALU_XOR                	when ((normal_exec_w = '1') and ((xor_w = '1') or (xori_w = '1'))) 	else
                	ALU_LESS_THAN_SIGNED   	when ((normal_exec_w = '1') and ((slt_w = '1') or (slti_w = '1'))) 	else
                	ALU_LESS_THAN_UNSIGNED 	when ((normal_exec_w = '1') and ((sltu_w = '1') or (sltiu_w = '1'))) 	else
                	ALU_BEQ 		when ((normal_exec_w = '1') and (beq_w = '1')) 				else
                	ALU_BNE 		when ((normal_exec_w = '1') and (bne_w = '1')) 				else
                	ALU_BLT 		when ((normal_exec_w = '1') and (blt_w = '1')) 				else
                	ALU_BGE 		when ((normal_exec_w = '1') and (bge_w = '1')) 				else
                	ALU_BLTU 		when ((normal_exec_w = '1') and (bltu_w = '1')) 			else
                	ALU_BGEU 		when ((normal_exec_w = '1') and (bgeu_w = '1')) 			else
                	ALU_NONE;

END behavior;





