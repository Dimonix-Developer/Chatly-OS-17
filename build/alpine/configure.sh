#!/bin/sh
set -eu

echo "chatlyos" > /etc/hostname
cat > /etc/motd <<'EOF'
  ____ _           _ _          ___  ____
 / ___| |__   __ _| | |_   _   / _ \/ ___|
| |   | '_ \/ _` | | | | | | | | | |
| |___| | | | (_| | | | |_| | | |_| | |___
 \____|_| |_|\__,_|_|_|\__, |  \___/\____|
                        |___/

Chatly OS 17 • SystemBox Edition
EOF

# This profile targets the x86/v86 guest, not ARM64/QEMU UART.
rc-update add networking boot 2>/dev/null || true
