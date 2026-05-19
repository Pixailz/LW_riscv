TARGET ?= test

ARCH = rv32i
ABI = ilp32

TOOLCHAIN = riscv64-elf
CC      = $(TOOLCHAIN)-gcc
OBJCOPY = $(TOOLCHAIN)-objcopy
OBJDUMP = $(TOOLCHAIN)-objdump

CFLAGS  = -march=$(ARCH) -mabi=$(ABI) -nostdlib -ffreestanding -O0
LDFLAGS = -T linker.ld -nostdlib

SRC_DIR = src
SRC_DIR_ASM = $(SRC_DIR)/asm
SRC_DIR_C = $(SRC_DIR)/c
OBJ_DIR = obj
BIN_DIR = bin

CRT0_SRC = $(SRC_DIR)/crt0.S

ASM_OBJ_DIR = $(OBJ_DIR)/asm
ASM_BIN_DIR = $(BIN_DIR)/asm

C_OBJ_DIR = $(OBJ_DIR)/c
C_BIN_DIR = $(BIN_DIR)/c

ASM_ELF = $(ASM_OBJ_DIR)/$(TARGET).elf
ASM_BIN = $(ASM_BIN_DIR)/$(TARGET).bin

C_OBJ = $(C_OBJ_DIR)/$(TARGET).o
C_ELF = $(C_OBJ_DIR)/$(TARGET).elf
C_BIN = $(C_BIN_DIR)/$(TARGET).bin

CRT0_OBJ = $(OBJ_DIR)/crt0.o

.NOTINTERMEDIATE: $(ASM_ELF) $(C_OBJ) $(C_ELF) $(CRT0_OBJ)
.PHONY: all asm c clean fclean re

all: c

asm: $(ASM_BIN)

c: $(C_BIN)

# =========================================================
# ASM standalone
# =========================================================

$(ASM_ELF): $(SRC_DIR_ASM)/$(TARGET).S
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

$(ASM_BIN): $(ASM_ELF)
	@mkdir -p $(dir $@)
	$(OBJCOPY) -O binary $< $@
	$(OBJDUMP) -d $<
	@echo "ASM target at $(abspath $@)"

# =========================================================
# C + crt0
# =========================================================

$(CRT0_OBJ): $(CRT0_SRC)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(C_OBJ): $(SRC_DIR_C)/$(TARGET).c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

$(C_ELF): $(CRT0_OBJ) $(C_OBJ)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(LDFLAGS) $(CRT0_OBJ) $(C_OBJ) -o $@

$(C_BIN): $(C_ELF)
	@mkdir -p $(dir $@)
	$(OBJCOPY) -O binary $< $@
	$(OBJDUMP) -d $<
	@echo "C target at $(abspath $@)"

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -rf $(BIN_DIR)

re: fclean all