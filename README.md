# Dual Boot Hot Buttons

Restart into Windows 11 from Arch Linux with a desktop shortcut. The shortcut uses UEFI BootNext for one restart and leaves your normal boot order unchanged.

## Install on Arch Linux

Requires a UEFI system with one active Windows Boot Manager entry on a GPT disk, systemd and a graphical polkit authentication agent. Developed on KDE Plasma.

1. Download the ZIP from **Code** then **Download ZIP** and extract it.
2. Open a terminal in the extracted folder containing `Linux`.
3. Run these commands. Only the package installation needs sudo.

```bash
sudo pacman -S --needed efibootmgr zenity polkit
bash Linux/install.sh
```

Search for **Restart into Windows** in the application launcher and pin it to your panel. Save your work before confirming. Approve the authentication prompt to schedule Windows and restart.

The installer also checks the boot entry. To check again without restarting, run `bash Linux/restart-windows --check`. It prints the Windows entry number and refuses to select a target if a one time boot is already pending or the match is ambiguous.

## Uninstall

Unpin the shortcut, then run the following commands.

```bash
rm -f ~/.local/share/applications/restart-windows.desktop
rm -f ~/.local/share/restart-windows/{restart-windows,windows.png}
```
