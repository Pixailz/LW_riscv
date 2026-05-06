
# Risc-V ISA 32-bit, Multi Cycle CPU

This document describes the design of a 32-bit RISC-V ISA multi-cycle CPU, designed to be esaily pipelined, in Logic World

I try to implement the RISC-V ISA as much as possible

(Running Doom is on the way :D)


## Resources

- https://shakti.org.in/docs/risc-v-asm-manual.pdf
- https://msyksphinz-self.github.io/riscv-isadoc/html/rvi.html#slli
- https://docs.riscv.org/reference/isa/


## Design

### Clock

- The clock ticks at 3-4 Hz, which pulse every 3, 4 in game tick
   - the pulse signal is the rising edge

### Datapath

- I Have a bus controller wich redirect output of components to the correct bus via multiplexers
   - for now i have:
      1. BUS-DATA: for data transfer between components
	  2. BUS-ADDR: for address transfer between components
	  3. BUS-ALU-A: for ALU input A
	  4. BUS-ALU-B: for ALU input B
	  5. BUS-VIDEO: for video output (unused for now)
   - Input of components is hardwired to the desired bus

### Register File

- Register doesn't exist at index 0, so the register at index 0 is always 0

## Components

### Register File

- 31 registers, each 32 bits wide

Inputs:
- WriteData		[31:0] (BUS-DATA)
- rd			[4:0]
- rs1			[4:0]
- rs2			[4:0]
- RegWrite		1 bit

- Clk			1 bit

Outputs:
- ReadData1	[31:0] (BUS1-ALU-A)
- ReadData2	[31:0] (BUS-ALU-B)


---

# RAM
WriteData	[31:0] (BUS-DATA)
AddrIn		[31:0] (BUS-ADDR)
MemWrite	1 bit
MemLoad		1 bit

Clk			1 bit

## OUT
ReadData	[31:0] (MUX-DATA)




# PC

## IN
PCInData	[31:0] (BUS-ADDR)
PCLoad		1 bit
PC+1		1 bit

Clk 1 bit

## OUT
PCOutData	[31:0] (MUX-ADDR)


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
