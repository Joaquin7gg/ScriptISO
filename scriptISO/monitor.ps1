```PowerShell
while ($true) {
    $ram = Get-CimInstance Win32_OperatingSystem
    $disco = Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='C:'"

    Write-Host "RAM libre: " ($ram.FreePhysicalMemory / 1MB)
    Write-Host "Disco libre: " ($disco.FreeSpace / 1GB)

    Start-Sleep 5
    Clear-Host
}
```
