#!/bin/sh
set -eu

echo "chatly-os" > /etc/hostname
cat > /etc/motd <<'EOF'
  ____ _           _ _
 / ___| |__   __ _| | |_   _   OS
| |   | '_ \\ / _` | | | | | |
| |___| | | | (_| | | | |_| |
 \\____|_| |_|\\__,_|_|_|\\__, |
                         |___/

Welcome to Chatly OS for SystemBox.
Base: Alpine Linux ARM64
EOF

# The QEMU virt machine exposes its first PL011 UART as ttyAMA0.
# Keep both the local framebuffer console and the serial console enabled.
if [ -f /boot/startup.nsh ]; then
  sed -i 's/console=tty0/console=tty0 console=ttyAMA0/' /boot/startup.nsh
fi
if [ -f /etc/inittab ]; then
  sed -i 's/ttyS0/ttyAMA0/g' /etc/inittab
fi
if [ -f /etc/securetty ]; then
  echo ttyAMA0 >> /etc/securetty
fi

# Enable DHCP for the QEMU user-mode network interface.
rc-update add networking boot 2>/dev/null || true

# Temporary local-only console credential for this development image.
echo 'root:chatlyos' | chpasswd
