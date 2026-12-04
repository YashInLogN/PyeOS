# PyeOS

A hobby operating system for ARM64, built on the Linux kernel as a learning project.
The goal is to understand the whole boot chain by building every layer around the kernel myself:
firmware, bootloader, kernel, init and userland.

PyeOS is a Linux distribution, not a from-scratch kernel. The kernel is Linux, and the
init, filesystem layout, scripts and userland are written for this project.

## Boot chain

    firmware (QEMU/UEFI) -> bootloader -> Linux kernel -> initramfs -> /init (PID 1) -> shell

## Status

- [x] Stage 1: boot Linux in QEMU with a custom `/init` and BusyBox userland
- [ ] Stage 2: build the kernel from source with a custom config
- [ ] Stage 3: disk image with a real bootloader (GRUB-EFI)
- [ ] Stage 4: real root filesystem and package set
- [ ] Stage 5: graphical "Hello World" with a dark theme

## Repository layout

| Folder | Purpose |
|---|---|
| `kernel/` | Kernel source and build notes |
| `config/` | Kernel and system configuration |
| `scripts/` | `init`, initramfs builder, QEMU launcher |
| `packages/` | Userland packages |
| `desktop/` | Graphical environment (later) |
| `images/` | Bootable disk images (later) |
| `tests/` | Small ELF and syscall experiments |
| `docs/` | Notes on what I learned |

## Try it

Requires Ubuntu 22.04 on ARM64 and: `qemu-system-arm busybox-static cpio`

```bash
mkdir -p build
sudo cp /boot/vmlinuz-$(uname -r) build/vmlinuz
sudo chown $USER build/vmlinuz
zcat build/vmlinuz > build/Image

./scripts/mkinitramfs.sh
./scripts/run-qemu.sh
```

Exit QEMU with `Ctrl-A`, then `X`.

## What I'm learning

ELF format, processes, system calls (`svc #0` on AArch64), `fork`/`execve`,
how the kernel loads a program, and what PID 1 does.
