#!/usr/bin/bash
set -eu
cd "$(dirname "$0")"
if (( EUID == 0 )); then echo "Run as your desktop user, without sudo." >&2; exit 1; fi
for tool in zenity pkexec efibootmgr systemctl; do
    command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }
done
if ! entry=$(bash restart-windows --check); then
    echo "Check efibootmgr for a pending BootNext or missing/duplicate Windows entries." >&2
    exit 1
fi
base="$HOME/.local/share"
dir="$base/restart-windows"
[[ $dir =~ ^/[a-zA-Z0-9_./-]+$ ]] || { echo "Unsupported home path." >&2; exit 1; }
install -Dm755 restart-windows "$dir/restart-windows"
install -Dm644 windows.png "$dir/windows.png"
mkdir -p "$base/applications"
cat > "$base/applications/restart-windows.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Restart into Windows
Comment=Boot Windows once without changing the normal boot order
Exec=$dir/restart-windows
Icon=$dir/windows.png
Categories=System;
Keywords=Windows;Reboot;Restart;Dual Boot;
Terminal=false
StartupNotify=false
DESKTOP
echo "Installed Restart into Windows (Boot$entry)."
