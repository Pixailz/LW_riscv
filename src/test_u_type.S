.global _start
_start:
	xor x1, x1, x1
	xor x2, x2, x2
	xor x3, x3, x3

	addi x2, x0, %lo(data_1)
	addi x3, x0, %lo(data_2)

	lb x4, 0(x2)
	lb x5, 1(x2)

	lb x6, 0(x3)
	lb x7, 1(x3)

.section .data

data_base:

data_1:
	.word 0x11223344

space_area:
	.space 0x80

data_2:
	.word 0x55667788