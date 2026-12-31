onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/rst_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/mclk_cnt_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/clk_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/divclk_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/mclk_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/smclk_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/pc_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/instruction_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/hex0_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/hex1_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/hex2_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/hex3_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/hex4_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/hex5_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/ledr_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/sw_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/capin1_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/capin2_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/key_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/pwm_s
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/cpu_bus_en_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/data_addr_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/data_bus_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/gpio_hit_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/io_sel_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/mem_read_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/mem_write_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/bt_event_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/gie_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/inta_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/intr_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/key1_event_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/key2_event_w
add wave -noupdate -group RV32IMscMCU -radix hexadecimal /tb_rv32imscmcu/dut/key3_event_w
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/clk_i
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/rst_i
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/io_data_rd_i
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/div_busy_i
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/quotient_i
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/rem_i
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/alu_res_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/Branch_ctrl_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/brTaken_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/dtcm_addr_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/dtcm_data_rd_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/dtcm_data_wr_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/instruction_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/mclk_cnt_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/mul_ctrl_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/mul_res_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/pc_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/read_data1_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/read_data2_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/RegWrite_ctrl_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/wb_res_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/write_data_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/data_addr_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/data_wr_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/div_ctrl_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MemRead_ctrl_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MemWrite_ctrl_o
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/data_addr_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/gie_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/int_cycle1_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/int_cycle2_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/int_ret_addr_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/int_target_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/int_type_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/inta_w
add wave -noupdate -group RV32IM -radix hexadecimal /tb_rv32imscmcu/dut/CPU/reti_w
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/Branch_ctrl_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/brTaken_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/instruction_o
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/itcm_addr_w
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/Jal_ctrl_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/Jalr_ctrl_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/next_pc_w
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/pc_ena_w
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/pc_plus4_q
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/pc_q
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/PChold_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/int_jump_i
add wave -noupdate -group IFETCH -radix hexadecimal /tb_rv32imscmcu/dut/CPU/IFE/int_target_i
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/instruction_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/opc_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/rs1_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/rs2_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/rd_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/read_data1_o
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/read_data2_o
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/SignExt_o
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/Iimm_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/SBimm_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/Simm_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/UJimm_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/Uimm_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/write_data_w
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/alu_res_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/RegWrite_ctrl_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/MemtoReg_ctrl_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/int_ret_addr_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/int_type_data_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/int_type_q
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/IntCycle1_ctrl_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/IntCycle2_ctrl_i
add wave -noupdate -group IDECODE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/ID/Reti_ctrl_i
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate /tb_rv32imscmcu/dut/CPU/ID/RF_q
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/instruction_i
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/opc_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/RegWrite_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/ALUSrc_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/MemRead_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/MemWrite_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Branch_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Jal_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Jalr_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/UpperIm_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/ALUOp_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/WBSrc0_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/WBSrc1_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/PChold_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/DIVbusy_i
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/DIVctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/add_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/addi_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/and_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/andi_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/auipc_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/beq_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/bge_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/bgeu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/blt_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/bltu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/bne_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/branch_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/div_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/divu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Itype_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/jal_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/jalr_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lb_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lbu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/ld_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lh_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lhu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lui_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lw_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/lwu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/mul_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/or_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/ori_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/rem_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/remu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Rtype_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sb_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/SBtype_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sh_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sll_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/slli_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/slt_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/slti_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sltiu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sltu_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sra_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/srai_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/srl_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/srli_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/st_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Stype_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sub_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/sw_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/UJtype_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Utype_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/xor_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/xori_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/div_instr_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/div_seen_busy_q
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/int_cycle1_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/int_cycle2_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/int_state_d
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/int_state_q
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/inta_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/IntCycle1_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/IntCycle2_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/intr_i
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/normal_exec_w
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/Reti_ctrl_o
add wave -noupdate -group CONTROL -radix hexadecimal /tb_rv32imscmcu/dut/CPU/CTL/reti_w
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/A_i
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/B_i
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/A_high
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/A_low
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/B_high
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/B_low
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/M
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/P0
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/P1
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/P2
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/P3
add wave -noupdate -group MULTIPLIER -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MUL16/Res_o
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/pc_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/read_data1_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/read_data2_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/sign_extend_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/ALUOp_ctrl_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/ALUSrc_ctrl_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/UpperIm_ctrl_i
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/ain_w
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/bin_w
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/addr_gen_o
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/alu_res_o
add wave -noupdate -group EXECUTE -radix hexadecimal /tb_rv32imscmcu/dut/CPU/EXE/brTaken_o
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group CLOCK_TREE -radix hexadecimal /tb_rv32imscmcu/dut/CLK_TREE/areset_i
add wave -noupdate -group CLOCK_TREE -radix hexadecimal /tb_rv32imscmcu/dut/CLK_TREE/baseclk_i
add wave -noupdate -group CLOCK_TREE -radix hexadecimal /tb_rv32imscmcu/dut/CLK_TREE/divclk_o
add wave -noupdate -group CLOCK_TREE -radix hexadecimal /tb_rv32imscmcu/dut/CLK_TREE/mclk_o
add wave -noupdate -group CLOCK_TREE -radix hexadecimal /tb_rv32imscmcu/dut/CLK_TREE/smclk_o
add wave -noupdate -group CLOCK_TREE -radix hexadecimal /tb_rv32imscmcu/dut/CLK_TREE/locked_o
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/clk_i
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/rst_i
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/read_data1_i
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/read_data2_i
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/Ads_q
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/Aout_q
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/Bds_q
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/Bout_q
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/Ain_o
add wave -noupdate -group SYNC -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/SYNC_INST/Bin_o
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/mclk_i
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/divclk_i
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/divrst_w
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/rst_i
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIVctrl_i
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/div_req_q
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/req_d
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/req_s1
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/req_s2
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/read_data1_i
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/read_data2_i
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/Ain_w
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/Bin_w
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/state_q
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIVbusy_o
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/divbusy_w
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/quotient_w
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/residue_w
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/quotient_result_q
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/rem_result_q
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/Quotient_o
add wave -noupdate -group DIV_ACCELERATOR -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/Rem_o
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/divclk_i
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/divrst_i
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/divena_i
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/Ain_i
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/Bin_i
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/busy_q
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/cnt_q
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/dividend_q
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/divisor_q
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/quotient_o
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/residue_q
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/divbusy_o
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/quotient_o
add wave -noupdate -group DIVIDER -radix hexadecimal /tb_rv32imscmcu/dut/DIV_ACC/DIV/residue_o
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group BIDIR_CPU -radix hexadecimal /tb_rv32imscmcu/dut/CPU_BIDIR/Din
add wave -noupdate -group BIDIR_CPU -radix hexadecimal /tb_rv32imscmcu/dut/CPU_BIDIR/Dout
add wave -noupdate -group BIDIR_CPU -radix hexadecimal /tb_rv32imscmcu/dut/CPU_BIDIR/en
add wave -noupdate -group BIDIR_CPU -radix hexadecimal /tb_rv32imscmcu/dut/CPU_BIDIR/IOpin
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group BIDIR_GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/GPIO_BIDIR/Din
add wave -noupdate -group BIDIR_GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/GPIO_BIDIR/Dout
add wave -noupdate -group BIDIR_GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/GPIO_BIDIR/en
add wave -noupdate -group BIDIR_GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/GPIO_BIDIR/IOpin
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group DMEMORY -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MEM/wrclk_w
add wave -noupdate -group DMEMORY -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MEM/dtcm_addr_i
add wave -noupdate -group DMEMORY -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MEM/dtcm_data_rd_o
add wave -noupdate -group DMEMORY -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MEM/dtcm_data_wr_i
add wave -noupdate -group DMEMORY -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MEM/MemRead_ctrl_i
add wave -noupdate -group DMEMORY -radix hexadecimal /tb_rv32imscmcu/dut/CPU/MEM/MemWrite_ctrl_i
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/wrclk_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rst_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/addr_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/io_sel_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/MemRead_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/MemWrite_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/HEX0_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/HEX1_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/HEX2_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/HEX3_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/HEX4_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/HEX5_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/LEDR_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/SW_i
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/data_bus_io
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/gpio_hit_o
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/gpio_data_in_w
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/gpio_data_out_w
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_hex0
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_hex1
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_hex2
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_hex3
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_hex4
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_hex5
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_ledr
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/cs_sw
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_hex0
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_hex1
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_hex2
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_hex3
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_hex4
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_hex5
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_ledr
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/rd_sw
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/hex0_q
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/hex1_q
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/hex2_q
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/hex3_q
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/hex4_q
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/hex5_q
add wave -noupdate -group GPIO -radix hexadecimal /tb_rv32imscmcu/dut/U_GPIO/ledr_q
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group PWM_BT -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_PWM/btouten_i
add wave -noupdate -group PWM_BT -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_PWM/btoutmd_i
add wave -noupdate -group PWM_BT -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_PWM/equ0_i
add wave -noupdate -group PWM_BT -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_PWM/equ1_i
add wave -noupdate -group PWM_BT -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_PWM/pwm_o
add wave -noupdate -group PWM_BT -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_PWM/pwm_q
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/btcl0_i
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/btcl1_i
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/btclr_i
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/btcnt_o
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/btcnt_q
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/bthold_i
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/btssel_i
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/equ0_o
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/equ0_w
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/equ1_o
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/equ1_w
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/presc_q
add wave -noupdate -group BT_counter -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/U_COUNTER/tick_w
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/rst_i
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/smclk_i
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btctl1_q
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btctl1_s1
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btctl1_s2
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btclr_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/bthold_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btint_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btssel_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btcl0_q
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btcl0_s1
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btcl0_s2
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btcmpr0_q
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/btcnt_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/bt_event_smclk_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/equ0_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/equ1_w
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/bt_event_o
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/event_sync1_q
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/event_sync2_q
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/event_sync3_q
add wave -noupdate -group Basic_Timer -radix hexadecimal /tb_rv32imscmcu/dut/U_BT/event_toggle_q
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/addr_i
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/cs_pb_w
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/data_bus_io
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/io_sel_i
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/k1_d
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/k2_d
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/k3_d
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/key1_event_o
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/key1_i
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/key2_event_o
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/key2_i
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/key3_event_o
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/key3_i
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/MemRead_i
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/pb_bus_en_w
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/pb_data_in_w
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/pb_data_out_w
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/pb_hit_o
add wave -noupdate -group pushbuttons -radix hexadecimal /tb_rv32imscmcu/dut/U_PB/pb_val_w
TreeUpdate [SetDefaultTree]
quietly WaveActivateNextPane
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/bt_event_i
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/cs_ie_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/cs_ifg_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/cs_type_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/gie_i
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/ic_bus_en_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/ic_data_in_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/ic_data_out_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/ic_hit_o
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/ie_q
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/ifg_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/inta_d_q
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/inta_i
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/intr_o
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/irq_q
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/key1_event_i
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/key2_event_i
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/key3_event_i
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/serv_cycle1_q
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/serv_type_q
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/type_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/wr_ie_w
add wave -noupdate -group interrupt_controller -radix hexadecimal /tb_rv32imscmcu/dut/U_IC/wr_ifg_w
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {52700000 ps} 1} {{Cursor 2} {52799569 ps} 1}
quietly wave cursor active 1
configure wave -namecolwidth 314
configure wave -valuecolwidth 194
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
configure wave -timelineunits ps
update
WaveRestoreZoom {52345291 ps} {53965184 ps}
bookmark add wave bookmark2 {{36 ps} {116 ps}} 0
bookmark add wave bookmark3 {{0 ps} {1 ns}} 0
