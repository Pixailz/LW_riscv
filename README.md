
- https://shakti.org.in/docs/risc-v-asm-manual.pdf
- https://msyksphinz-self.github.io/riscv-isadoc/html/rvi.html#slli
- https://docs.riscv.org/reference/isa/

# Register

## IN
WriteData	[31:0] (BUS-DATA)
rd			[4:0]
rs1			[4:0]
rs2			[4:0]
RegWrite	1 bit

Clk			1 bit

# OUT
ReadData1	[31:0] (MUX-ALU-A)
ReadData2	[31:0] (MUX-ALU-B)


## Status

Working

# PC

## Note

An abstraction is on the PC, opcode is still 32bit length, but each address of the ram hold 32bit, so the PC will hold instructions indexes instead of instructions addresses
For example, if the PC is 0, it will fetch the instruction at address 0, if the PC is 1, it will fetch the instruction at address 1, and so on.

This Should change how the branch target is calculated
```
ORIGINAL
Branch target = PC + offset (in bytes)

MINE
Branch target = PC + (offset >> 2)
```

## IN
PCInData	[31:0] (BUS-ADDR)
PCLoad		1 bit
PC+1		1 bit

Clk 1 bit

## OUT
PCOutData	[31:0] (MUX-ADDR)


# RAM
WriteData	[31:0] (BUS-DATA)
AddrIn		[31:0] (BUS-ADDR)
MemWrite	1 bit
MemLoad		1 bit

Clk			1 bit

## OUT
ReadData	[31:0] (MUX-DATA)

# IR

## IN
IRInData	[31:0] (BUS-DATA)
IRLoad		1 bit

Clk

# Main Contol Unit

## IN
Opcode		[6:0] (IR[6:0])

## OUT

ALUOp		[1:0]
+AllControl needed in *-type instructions


## ALU Control Unit

## IN
funct3	[2:0] (IR[14:12])
funct7	[6:0] (IR[31:25])
ALUOp	[1:0] (Main Control Unit)

## OUT
ALUControl	[3:0]
IllegalInstruction	1 bit
