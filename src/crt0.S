.global _start
.extern main

_start:
	# ============== #
	# Setup Register #

	xor		ra,  ra,  ra		# x01: Return Address
	la		sp,  __stack_top	# x02: Stack Pointer
	xor		gp,  gp,  gp		# x03: Global Pointer
	xor		tp,  tp,  tp		# x04: Thread Pointer

	xor		t0,  t0,  t0		# x05: Temporaire 0
	xor		t1,  t1,  t1		# x06: Temporaire 1
	xor		t2,  t2,  t2		# x07: Temporaire 2

	xor		fp,  s0,  s0		# x08: Frame Pointer / Saved Register 0
	xor		s1,  s1,  s1		# x09: Saved Register 1

	xor		a0,  a0,  a0		# x10: Arg0 / retv0
	xor		a1,  a1,  a1		# x11: Arg1 / retv1
	xor		a2,  a2,  a2		# x12: Arg2
	xor		a3,  a3,  a3		# x13: Arg3
	xor		a4,  a4,  a4		# x14: Arg4
	xor		a5,  a5,  a5		# x15: Arg5
	xor		a6,  a6,  a6		# x16: Arg6
	xor		a7,  a7,  a7		# x17: Arg7

	xor		s2,  s2,  s2		# x18: Saved Register 2
	xor		s3,  s3,  s3		# x19: Saved Register 3
	xor		s4,  s4,  s4		# x20: Saved Register 4
	xor		s5,  s5,  s5		# x21: Saved Register 5
	xor		s6,  s6,  s6		# x22: Saved Register 6
	xor		s7,  s7,  s7		# x23: Saved Register 7
	xor		s8,  s8,  s8		# x24: Saved Register 8
	xor		s9,  s9,  s9		# x25: Saved Register 9
	xor		s10, s10, s10		# x26: Saved Register 10
	xor		s11, s11, s11		# x27: Saved Register 11

	xor		t3, t3, t3			# x28: Temporaire 3
	xor		t4, t4, t4			# x29: Temporaire 4
	xor		t5, t5, t5			# x30: Temporaire 5
	xor		t6, t6, t6			# x31: Temporaire 6

	# ============== #

	call main

end:
	beq x0, x0, end
