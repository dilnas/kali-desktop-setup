#!/usr/bin/env bash
# Windows VM for iTunes / Apple Music. Usage: run.sh [path-to-windows.iso]
# Without an ISO argument it boots the installed system.
set -euo pipefail
cd "$(dirname "$0")"
DISK=windows.qcow2
SHARE="${SHARE:-$HOME/Music}"   # visible in Windows as \\10.0.2.4\qemu
[ -f "$DISK" ] || qemu-img create -f qcow2 "$DISK" 60G
ISO_ARGS=()
[ "${1:-}" ] && ISO_ARGS=(-drive "file=$1,media=cdrom" -boot d)
exec qemu-system-x86_64 \
  -enable-kvm -cpu host -smp 4 -m 6G \
  -machine q35 \
  -drive "file=$DISK,if=ide,format=qcow2" "${ISO_ARGS[@]}" \
  -vga std -display gtk \
  -device qemu-xhci -device usb-tablet \
  -device usb-host,vendorid=0x05ac \
  -nic "user,model=e1000,smb=$SHARE"
