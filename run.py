import sys
from pathlib import Path

LEN_TO_PACK = 4
MASK = (1 << 4) - 1
FULL_MASK = (1 << LEN_TO_PACK * 8) - 1
MID = int((LEN_TO_PACK * 8) / 2)
ZERO = int(0).to_bytes(LEN_TO_PACK)
FILE_OUT = "./tmp"

def pack(data: int):
	for i in range(0, LEN_TO_PACK):
		il = 4 * i
		ih = 4 * ((LEN_TO_PACK * 2) - i - 1)
		tmpA = data & (MASK << il)
		tmpB = data & MASK << ih
		data &= (FULL_MASK ^ (MASK << ih)) & (FULL_MASK ^ (MASK << il))
		data |= tmpB >> ih << il | tmpA >> il << ih
	return data.to_bytes(4)
	# return data

def test_increment(n_byte = 0xffffff):
	with open(FILE_OUT, "wb") as f:
		for i in range(0, n_byte + 1):
			f.write(pack(i + 1))

			if i and i % 0x10_0000 == 0:
				print(f"Done {hex(i)} byte")


def test_number(n, n_byte = 0xffffff):
	with open(FILE_OUT, "wb") as f:
		for i in range(0, n_byte + 1):
			f.write(pack(n))

			if i and i % 0x10_0000 == 0:
				print(f"Done {hex(i)} byte")

def test_instruction(funct7, rs2, rs1, funct3, rd, operande, n_iter = 1, spacing = 0):
	instruction = operande | rd << 7 | funct3 << 12 | rs1 << 15 | rs2 << 20 | funct7 << 25
	instruction = pack(instruction)

	with open(FILE_OUT, "wb") as f:
		for i in range(0, n_iter):
			f.write(instruction)
			for j in range(0, spacing):
				f.write(ZERO)
				if i + j and (i + j) % 0x10_0000 == 0:
					print(f"Done {hex(i + j)} byte")

if __name__ == "__main__":
	# test_increment(0xffff)
	# test_number(0)
	# test_instruction( # ADD
	# 	0b0000000,
	# 	0b00001,
	# 	0b00010,
	# 	0b000,
	# 	0b00001,
	#   0b011_0011
	# 	0xff * 4,
	# 	1
	# )
	# test_instruction( # ADDI
	# 	0b0000000,
	# 	0b00001,
	# 	0b00001,
	# 	0b000,
	# 	0b00001,
	# 	0b001_0011,
	# 	1,
	# 	0xff * 1000
	# )

	print(Path(FILE_OUT).absolute())
