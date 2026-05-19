.global _start

_start:
	# =========================================================
	# B-TYPE EDGE CASES
	# =========================================================

	addi x1, x0, 10
	addi x2, x0, 20
	addi x3, x0, -1

	# =========================================================
	# NOT TAKEN / EQUALITY
	# =========================================================

	# -------------------------
	# BEQ not taken : 10 != 20
	# -------------------------
	xor x4, x4, x4
	beq x1, x2, beq_end
	addi x4, x0, 1
beq_end:

	# -------------------------
	# BNE not taken : 10 == 10
	# -------------------------
	xor x5, x5, x5
	bne x1, x1, bne_end
	addi x5, x0, 1
bne_end:

	# -------------------------
	# BGE signed equality : 10 >= 10
	# -------------------------
	addi x6, x0, 1
	bge x1, x1, bge_end
	xor x6, x6, x6
bge_end:

	# -------------------------
	# BGEU unsigned equality : -1 >= -1
	# -------------------------
	addi x7, x0, 1
	bgeu x3, x3, bgeu_end
	xor x7, x7, x7
bgeu_end:

	# =========================================================
	# SIGNED VS UNSIGNED
	# =========================================================
	# signed:   -1 < 10        true
	# unsigned: 0xFFFFFFFF < 10 false

	addi x8, x0, 1
	blt x3, x1, signed_ok
	xor x8, x8, x8
signed_ok:

	xor x9, x9, x9
	bltu x3, x1, unsigned_end
	addi x9, x0, 1
unsigned_end:

	# =========================================================
	# NOT TAKEN COMPARISONS
	# =========================================================
	# -------------------------
	# BLT not taken : 20 < 10 false
	# -------------------------
	xor x10, x10, x10
	blt x2, x1, blt_end
	addi x10, x0, 1
blt_end:

	# -------------------------
	# BGE not taken : 10 >= 20 false
	# -------------------------
	xor x11, x11, x11
	bge x1, x2, bge_end_2
	addi x11, x0, 1
bge_end_2:

	# -------------------------
	# BLTU not taken : 20 < 10 false
	# -------------------------
	xor x12, x12, x12
	bltu x2, x1, bltu_end
	addi x12, x0, 1
bltu_end:

	# -------------------------
	# BGEU not taken : 10 >= 20 false
	# -------------------------
	xor x13, x13, x13
	bgeu x1, x2, bgeu_end_2
	addi x13, x0, 1
bgeu_end_2:

	# =========================================================
	# BACKWARD BRANCH
	# =========================================================
	add x14, x0, x0
	addi x15, x0, 3
loop:
	addi x14, x14, 1
	blt x14, x15, loop

	# =========================================================
	# FINAL STATE
	# =========================================================

	# setup
	# x1  = 0x0000000A
	# x2  = 0x00000014
	# x3  = 0xFFFFFFFF

	# not taken / equality
	# x4  = 0x00000001
	# x5  = 0x00000001
	# x6  = 0x00000001
	# x7  = 0x00000001

	# signed vs unsigned
	# x8  = 0x00000001
	# x9  = 0x00000001

	# not taken comparisons
	# x10 = 0x00000001
	# x11 = 0x00000001
	# x12 = 0x00000001
	# x13 = 0x00000001

	# backward branch
	# x14 = 0x00000003
	# x15 = 0x00000003

	# x0  = 0x00000000