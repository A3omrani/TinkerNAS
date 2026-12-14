# TinkerNAS OS
Lightweight NAS image for ASUS Tinker Board (RK3288, ARMv7/armhf).

Status: v0.0.1 pre-alpha; not hardware tested. This repository provides a bootstrap installer for an existing compatible Debian/Armbian installation, not a bootable image yet.

## Quick start
Flash a supported board-specific Armbian image, boot it, then run `sudo bash scripts/bootstrap.sh`. The installer adds Samba, NFS, SMART tools and optional Transmission (`INSTALL_TRANSMISSION=1`). It does not format disks, create public shares or expose a web UI. Configure authenticated shares manually before use.

## Roadmap
- Verify board model, kernel, bootloader and armhf package availability.
- Build a reproducible board-specific image with pinned Armbian revision.
- Add authenticated web dashboard and safe disk/share management.
- Add optional ARM32-compatible applications and backup tools.
- Test boot, Ethernet, USB storage and upgrade/rollback on physical hardware.

See docs/architecture.md. CI checks shell syntax; it does not certify bootability.
