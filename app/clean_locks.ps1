$lockDir = "C:\Users\Welcome - Pc\.android\avd\AksharSaathiEmulator.avd\hardware-qemu.ini.lock"
$lockFile = "C:\Users\Welcome - Pc\.android\avd\AksharSaathiEmulator.avd\multiinstance.lock"

if (Test-Path $lockDir) {
    Remove-Item -Path $lockDir -Recurse -Force
    Write-Output "Removed lock dir"
}
if (Test-Path $lockFile) {
    Remove-Item -Path $lockFile -Force
    Write-Output "Removed lock file"
}
Write-Output "Locks cleaned. Starting emulator..."
