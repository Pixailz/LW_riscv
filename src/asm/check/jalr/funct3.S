.global _start

_start:
	addi x1, x0, 1
	xor  x2, x2, x2

	# Invalid JALR:
	# opcode = 1100111
	# rd     = x1
	# rs1    = x0
	# imm    = 0
	# funct3 = 001  ; invalid for JALR
	.word 0x000010E7

	addi x2, x0, 1

	# =========================================================
	# EXPECTED STATE
	# =========================================================
	# IllegalInstruction = 1
	# PC = 0x8
	# x1 = 0x00000001
	# x2 = 0x00000000
	# x0 = 0x00000000