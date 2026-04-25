TARGET ?= main
ARCH = rv32i
ABI = ilp32

TOOLCHAIN = riscv64-elf
CC		= $(TOOLCHAIN)-gcc
AS		= $(TOOLCHAIN)-as
LD		= $(TOOLCHAIN)-ld
OBJCOPY	= $(TOOLCHAIN)-objcopy
OBJDUMP = $(TOOLCHAIN)-objdump

CFLAGS = -march=$(ARCH) -mabi=$(ABI) -nostdlib -ffreestanding -O0
LDFLAGS = -T linker.ld

SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = bin
TARGET_ASM = $(SRC_DIR)/$(TARGET).S
TARGET_ELF = $(OBJ_DIR)/$(TARGET).elf
TARGET_BIN = $(BIN_DIR)/$(TARGET).bin

all: $(TARGET_BIN)

$(TARGET_ELF): $(TARGET_ASM)
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

$(TARGET_BIN) : $(TARGET_ELF)
	$(OBJCOPY) -O binary $< $@
	$(OBJDUMP) -d $<
	@echo "Target at $(abspath $(TARGET_BIN))"

clean:
	rm -rf $(OBJ_DIR)/*.elf
	rm -rf $(BIN_DIR)/*.bin

re: clean all