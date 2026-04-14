while ($true) {
    $ram = Get-CimInstance Win32_OperatingSystem
    $disco = Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='C:'"
    $cpu = Get-Counter "\Processor(_Total)\% Processor Time"
    $juego = Get-Process FortniteClient-Win64-Shipping -ErrorAction SilentlyContinue

    Write-Host "Modo gaming"
    Write-Host "RAM libre: " ($ram.FreePhysicalMemory / 1MB)
    Write-Host "Disco libre: " ($disco.FreeSpace / 1GB)
    Write-Host "CPU: " $cpu.CounterSamples[0].CookedValue

    if ($juego) {
        Write-Host "Fortnite abierto"
    }
    else {
        Write-Host "Fortnite cerrado"
    }

    Start-Sleep 5
    Clear-Host
}
