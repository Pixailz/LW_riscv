.global _start

_start:
	addi x1, x0, 1
	xor x2, x2, x2

	jal x1, misaligned_target

	.2byte 0x0000

misaligned_target:
	addi x2, x0, 1

	# =========================================================
	# FINAL STATE
	# =========================================================
	# x1  = 0x00000001
	# x2  = 0x00000000
	# Should trap on jal x1, misaligned_target