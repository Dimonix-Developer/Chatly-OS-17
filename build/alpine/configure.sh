#!/bin/sh
set -eu

echo "Chatly OS" > /etc/hostname
cat > /etc/motd <<'EOF'
  ____ _           _ _
 / ___| |__   __ _| | |_   _   OS
| |   | '_ \ / _` | | | | | |
| |___| | | | (_| | | | |_| |
 \____|_| |_|\__,_|_|_|\__, |
                         |___/

Welcome to Chatly OS for SystemBox.
Base: Alpine Linux ARM64
EOF

# Keep the first image intentionally small and console-first.
# SystemBox's graphical guest display path is being integrated separately.
