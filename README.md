# Dual Boot Hot Buttons

Restart between Arch Linux and Windows 11 with a desktop shortcut.
Each shortcut selects the other operating system for a single restart
without changing your default boot order.

## Install on Arch Linux

Requires a UEFI system with one active Windows Boot Manager entry on a GPT disk, systemd and a graphical polkit authentication agent. Developed on KDE Plasma.

1. Download the ZIP from **Code -> Download ZIP** and extract it.
2. Open a terminal in the extracted folder containing `Linux`.
3. Run these commands. Only the package installation needs sudo.

```bash
sudo pacman -S --needed efibootmgr zenity polkit
bash Linux/install.sh
```

Search for **Restart into Windows** in the application launcher and pin it to your panel. Save your work before confirming. Approve the authentication prompt to schedule Windows and restart.

The installer also checks the boot entry. To check again without restarting, run `bash Linux/restart-windows --check`. It prints the Windows entry number and refuses to select a target if a one time boot is already pending or the match is ambiguous.

## Install on Windows 11

Requires a UEFI system with Arch Linux installed using systemd-boot
and administrator privileges. Currently supports English BCDEdit output.

1. Download the ZIP from **Code -> Download ZIP** and extract it.
2. Move the `Windows` folder somewhere permanent.
3. Right-click `Restart-into-Arch.cmd` and select **Show more options -> Send to -> Desktop (create shortcut)**.
4. Right-click the newly created shortcut and select **Properties -> Change Icon**.
5. Browse to `ArchLinux.ico` and apply the changes.
6. Rename the shortcut to **Restart into Arch Linux**.

Launch the shortcut, approve the administrator prompt and enter `y` to confirm the restart.

The script automatically detects the systemd-boot firmware entry.
If no matching entry or multiple matching entries are found, the
script exits without making changes.

## Uninstall on Arch Linux

Unpin the shortcut, then run the following commands.

```bash
rm -f ~/.local/share/applications/restart-windows.desktop
rm -f ~/.local/share/restart-windows/{restart-windows,windows.png}
```

## Uninstall on Windows 11

Delete the desktop shortcut and the Windows folder containing the script and icon.
