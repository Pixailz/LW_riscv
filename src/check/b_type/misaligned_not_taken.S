.global _start

_start:
	# =========================================================
	# B-TYPE MISALIGNED TARGET - NOT TAKEN
	# =========================================================

	addi x1, x0, 10
	addi x2, x0, 20

	xor x3, x3, x3

	# 10 != 20, branch not taken
	# target is misaligned, but must NOT trap
	beq x1, x2, misaligned_target

	addi x3, x0, 1
	beq x0, x0, end

	# Force target to be 2-byte aligned but not 4-byte aligned
	.2byte 0x0000

misaligned_target:
	addi x3, x0, -1

	.align 2
end:
	# =========================================================
	# FINAL STATE
	# =========================================================

	# x1 = 0x0000000A
	# x2 = 0x00000014
	# x3 = 0x00000001

	# MisalignedTrap = 0
	# x0 = 0x00000000