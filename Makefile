ARCH = x86_64
TARGET = $(ARCH)-efi
CC = $(ARCH)-linux-gnu-gcc
LD = $(ARCH)-linux-gnu-ld

CFLAGS = -I/usr/include/efi -I/usr/include/efi/$(ARCH) -fpic -ffreestanding -fno-stack-protector -fno-stack-check -fshort-wchar -mno-red-zone -mabi=ms
LDFLAGS = -L/usr/lib -nostdlib -znocombreloc -T/usr/lib/elf_$(ARCH)_efi.lds -shared -Bsymbolic /usr/lib/crt0-efi-$(ARCH).o

SRC = src/main.c
EFI_APP = build/sas.efi
ISO_DIR = iso
ISO_FILE = SAS.iso

all: $(ISO_FILE)

$(EFI_APP): $(SRC)
	mkdir -p build
	$(CC) $(CFLAGS) -o build/main.o -c $(SRC)
	$(LD) $(LDFLAGS) -o $(EFI_APP) build/main.o -lefi -lgnuefi

$(ISO_FILE): $(EFI_APP)
	mkdir -p $(ISO_DIR)/EFI/SAS
	mkdir -p $(ISO_DIR)/EFI/BOOT
	cp $(EFI_APP) $(ISO_DIR)/EFI/SAS/sas.efi
	cp $(EFI_APP) $(ISO_DIR)/EFI/BOOT/BOOTX64.EFI
	cp src/startup.nsh $(ISO_DIR)/startup.nsh
	xorriso -as mkisofs -r -o $(ISO_FILE) -V "SAS OS" --efi-boot-part --efi-boot-image -isohybrid-gpt-basdat -e EFI/BOOT/BOOTX64.EFI -no-emul-boot $(ISO_DIR)

clean:
	rm -rf build $(ISO_DIR) $(ISO_FILE)

run: $(ISO_FILE)
	qemu-system-x86_64 -bios /usr/share/ovmf/OVMF.fd -cdrom $(ISO_FILE) -nographic
