.global _start

_start:
	xor x1, x1, x1		# 0x0
	xor x2, x2, x2		# 0x4
	xor x3, x3, x3		# 0x8

	jal x1, first_func	# 0xc
	addi x3, x0, 1		# 0x10
	beq x0, x0, end		# 0x14

first_func:
	jalr x2, 1(x1)		# 0x18

end:
	# =========================================================
	# FINAL STATE
	# =========================================================
	# x1  = 0x00000010
	# x2  = 0x0000001c
	# x3  = 0x00000001
