.global _start

_start:

	addi x1, x0, 10
	addi x2, x0, 20
	addi x3, x0, 1
	xor x4, x4, x4
	xor x5, x5, x5

	bge x1, x1, end

	xor x3, x3, x3

end:
	addi x4, x0, 1
	addi x5, x0, 1