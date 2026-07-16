Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Win32 {
    [DllImport("user32.dll")] public static extern IntPtr FindWindow(string lpClassName, string lpWindowName);
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
}
"@

$procs = Get-Process | Where-Object { $_.MainWindowTitle -ne '' } | Select-Object ProcessName, MainWindowTitle, Id
Write-Output "=== Open Windows ==="
$procs | Format-Table -AutoSize

$emulatorProc = Get-Process | Where-Object { $_.ProcessName -match 'qemu' -and $_.MainWindowTitle -ne '' }
if ($emulatorProc) {
    $hwnd = $emulatorProc.MainWindowHandle
    [Win32]::ShowWindow($hwnd, 9)
    [Win32]::SetForegroundWindow($hwnd)
    Write-Output "Emulator window brought to front!"
} else {
    Write-Output "Emulator window process not found in foreground windows."
}
