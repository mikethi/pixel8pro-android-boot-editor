#!/usr/bin/env bash
set -Eeuo pipefail

IMAGE="${1:-}"

if [ -z "$IMAGE" ]; then
    printf '%s\n' "Usage: $0 <boot.img|init_boot.img|vendor_boot.img|vbmeta.img|dtbo.img|payload.bin>"
    return 2 2>/dev/null || true
fi

if [ ! -f "$IMAGE" ]; then
    printf 'ERROR: file not found: %s\n' "$IMAGE"
    return 1 2>/dev/null || true
fi

printf '%s\n' "============================================================"
printf '%s\n' "PIXEL 8 PRO IMAGE INSPECTION"
printf '%s\n' "============================================================"
printf 'File      : %s\n' "$IMAGE"
printf 'Size      : %s bytes\n' "$(stat -c '%s' "$IMAGE")"
printf 'SHA256    : %s\n' "$(sha256sum "$IMAGE" | awk '{print $1}')"
printf 'File type : '
file -b "$IMAGE"

printf '%s\n' ""
printf '%s\n' "First 64 bytes:"
od -An -tx1 -N64 "$IMAGE"

printf '%s\n' ""
printf '%s\n' "Read-only inspection complete."
