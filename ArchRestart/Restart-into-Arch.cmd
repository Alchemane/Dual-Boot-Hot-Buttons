@echo off
setlocal DisableDelayedExpansion
set "ARCH_FILE=%~f0"
cd /d "%SystemRoot%\System32"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$ErrorActionPreference='Stop'; $code=(Get-Content -LiteralPath $env:ARCH_FILE -Raw) -split '(?m)^:PowerShell\r?$',2; & ([scriptblock]::Create($code[1]))"
if errorlevel 1 pause
exit /b
:PowerShell
$ErrorActionPreference = 'Stop'
function FindArch($raw) {
    $ids = foreach ($block in ($raw -split '\r?\n\s*\r?\n')) {
        if ($block -match '(?im)^\s*path\s+\\EFI\\systemd\\systemd-bootx64\.efi\s*$' -and
            $block -match '(?im)^\s*identifier\s+(\{[a-f0-9]{8}-(?:[a-f0-9]{4}-){3}[a-f0-9]{12}\})\s*$') {
            $Matches[1]
        }
    }
    if (@($ids).Count -ne 1) { throw 'Expected one systemd-boot entry. No changes made.' }
    return $ids
}
$me = [Security.Principal.WindowsPrincipal]::new([Security.Principal.WindowsIdentity]::GetCurrent())
if (!$me.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process -FilePath $env:ARCH_FILE -Verb RunAs -WorkingDirectory "$env:SystemRoot\System32"
    return
}
$bcd = "$env:SystemRoot\System32\bcdedit.exe"
$entries = & $bcd /enum firmware /v
if ($LASTEXITCODE -ne 0) { throw 'Cannot read firmware entries.' }
$id = FindArch ($entries -join [Environment]::NewLine)
Write-Host "Found Arch systemd-boot $id"
if ((Read-Host 'Save your work. Restart into Arch Linux now? [y/N]') -ne 'y') { return }
& $bcd /set '{fwbootmgr}' bootsequence $id
if ($LASTEXITCODE -ne 0) { throw 'Could not select Arch. Restart cancelled.' }
& "$env:SystemRoot\System32\shutdown.exe" /r /t 0
if ($LASTEXITCODE -ne 0) { throw 'Restart failed. Arch may still be selected for the next boot.' }
