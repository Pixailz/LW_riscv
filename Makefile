TARGET ?= main
ARCH = rv32i
ABI = ilp32

TOOLCHAIN = riscv64-elf
CC		= $(TOOLCHAIN)-gcc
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

$(OBJ_DIR)/%.elf: $(SRC_DIR)/%.S
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

$(BIN_DIR)/%.bin: $(OBJ_DIR)/%.elf
	@mkdir -p $(dir $@)
	$(OBJCOPY) -O binary $< $@
	$(OBJDUMP) -d $<
	@echo "Target at $(abspath $@)"

clean:
	rm -rf $(TARGET_ELF)
	rm -rf $(TARGET_BIN)

fclean:
	rm -rf $(OBJ_DIR)
	rm -rf $(BIN_DIR)

re: clean all