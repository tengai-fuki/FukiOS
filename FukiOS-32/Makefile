SEKTOR = 64
GOMIBA  = gomiba
TARGET = fukios.bin
OBJ    = $(GOMIBA)/boot.o $(GOMIBA)/kakushin.o $(GOMIBA)/gamen.o $(GOMIBA)/kenban.o

.PHONY: all unten

all: $(TARGET)
$(TARGET): $(GOMIBA)/mbr.bin $(GOMIBA)/kernel.bin
	cat $(GOMIBA)/mbr.bin $(GOMIBA)/kernel.bin > $(TARGET)
	truncate -s $$(( ($(SEKTOR) + 1) * 512 )) $(TARGET)

#-----------------------------------------------------------------------------------------------

$(GOMIBA)/mbr.bin: bootloader/mbr.asm
	@mkdir -p $(GOMIBA)
	nasm -f bin -DKERNEL_SECTORS=$(SEKTOR) bootloader/mbr.asm -o $(GOMIBA)/mbr.bin

$(GOMIBA)/kernel.bin: $(OBJ) bootloader/linker.ld
	ld -m elf_i386 -T bootloader/linker.ld $(OBJ) -o $(GOMIBA)/fukios.elf
	objcopy -O binary $(GOMIBA)/fukios.elf $(GOMIBA)/kernel.bin

$(GOMIBA)/boot.o: bootloader/boot.asm
	@mkdir -p $(GOMIBA)
	nasm -f elf32 bootloader/boot.asm -o $(GOMIBA)/boot.o

$(GOMIBA)/%.o: kakushin/%.fpp kumikomi/*.fph
	@mkdir -p $(GOMIBA)
	tfc -m32 -Ikumikomi -c $< -o $@

#-----------------------------------------------------------------------------------------------

unten: $(TARGET)
	qemu-system-i386 -drive format=raw,file=$(TARGET)
