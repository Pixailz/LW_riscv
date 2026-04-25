.globl _start

	# xor x1, x1, x1
	# addi x1, x1, 7
	# slli x1, x1, 2


	# xor x1, x1, x1
	# xor x2, x2, x2
	# xor x3, x3, x3
	# xor x4, x4, x4
	# xor x5, x5, x5

	# addi x1, x1, 0x0014

	# lb x2, 0x0000(x1)
	# lb x3, 0x0001(x1)
	# lb x4, 0x0002(x1)
	# lb x5, 0x0003(x1)

_start:
	xor x1, x1, x1
	xor x2, x2, x2
	xor x3, x3, x3
	xor x4, x4, x4
	xor x5, x5, x5

	addi x1, x1, 0x0014

	lb x2, 0x0000(x1)
	lb x3, 0x0001(x1)
	lb x4, 0x0002(x1)
	lb x5, 0x0003(x1)