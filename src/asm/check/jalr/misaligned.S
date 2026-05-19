.global _start

_start:
	xor x1, x1, x1		# 0x0
	xor x2, x2, x2		# 0x4
	xor x3, x3, x3		# 0x8

	jal x1, first_func	# 0xc
	beq x0, x0, end		# 0x10

first_func:
	addi x2, x0, 1		# 0x14
	jalr x3, 2(x1)		# 0x18

end:

	# =========================================================
	# FINAL STATE
	# =========================================================
	# PC  = 0x00000018

	# x1  = 0x00000010
	# x2  = 0x00000001
	# x3  = 0x00000000
