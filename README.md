# SAS OS

SAS OS is a proof-of-concept operating system designed to boot on UEFI systems. It is written in C and Assembly and built using `gcc` and `nasm`. The result is a bootable ISO file that can be run in QEMU.

## Features

*   A simple UEFI application that serves as the "kernel".
*   A boot animation with an ASCII art banner and a progress bar.
*   A Makefile-based build system to automate the build process.
*   A bootable ISO that can be run in QEMU.

## Project Structure

*   `src/`: Contains the source code for the OS.
    *   `main.c`: The main C file for the UEFI application.
    *   `startup.nsh`: A startup script for the EFI shell.
*   `Makefile`: The build script to compile the OS and create the bootable ISO.
*   `SAS.iso`: The final bootable ISO image.
*   `build/`: Directory for intermediate build files.
*   `iso/`: A temporary directory used to stage the files for the ISO image.

## How to Build

To build the OS, you need to have the following dependencies installed:
*   `gcc`
*   `nasm`
*   `make`
*   `xorriso`
*   `gnu-efi`

Once you have the dependencies, you can build the ISO by running:

```bash
make
```

This will create the `SAS.iso` file in the root directory.

## How to Run

To run the OS, you need to have `qemu-system-x86_64` and `ovmf` installed.

You can run the OS in QEMU with the following command:

```bash
make run
```

Alternatively, you can run QEMU manually:

```bash
qemu-system-x86_64 -bios /usr/share/ovmf/OVMF.fd -cdrom SAS.iso
```

This will start QEMU and boot into the SAS OS.
