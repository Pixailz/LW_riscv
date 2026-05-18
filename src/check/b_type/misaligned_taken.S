.global _start

_start:
	# =========================================================
	# B-TYPE MISALIGNED TARGET - TAKEN
	# =========================================================

	addi x1, x0, 10
	addi x2, x0, 10

	xor x3, x3, x3

	# 10 == 10, branch taken
	# target is misaligned, must trap before target execution
	beq x1, x2, misaligned_target

	addi x3, x0, -1

	# Force target to be 2-byte aligned but not 4-byte aligned
	.2byte 0x0000

misaligned_target:
	addi x3, x0, 1

	# =========================================================
	# EXPECTED STATE
	# =========================================================

	# MisalignedTrap = 1
	# CPU halted on branch
	# target instruction not executed

	# x1 = 0x0000000A
	# x2 = 0x0000000A
	# x3 = 0x00000000

	# x0 = 0x00000000