Import-Module "$PSScriptRoot\..\lib\PSMenu" -Force

function Get-SysInfo {
    clear-Host
    $Computer = Get-CimInstance Win32_ComputerSystem
    $OS = Get-CimInstance Win32_OperatingSystem
    $CPU = Get-CimInstance Win32_Processor
    $GPU = Get-CimInstance Win32_VideoController
    $Memory = Get-CimInstance Win32_PhysicalMemory
    $Disk = Get-CimInstance Win32_DiskDrive

    
    $TotalMemory = [float]0.0
    foreach ($mem in $Memory.Capacity) {
        $TotalMemory += $mem
    }
    
    
    $ComputerInfo = @{
        "Manufacturer" = $Computer.Manufacturer
        "Model"        = $Computer.Model
    }
    $OSInfo = @{        
        "Name"         = $OS.Caption
        "Version"      = $OS.Version
        "Build Number" = $OS.BuildNumber
    }

    $CPUInfo = @{
        "Name"                         = $CPU.Name
        "Manufacturer"                 = $CPU.Manufacturer 
        "Number Of Cores"              = $CPU.NumberOfCores
        "Number Of Logical Processors" = $CPU.NumberOfLogicalProcessors
        "MaxClock Speed"               = $CPU.MaxClockSpeed
    }
    $GPUInfo = @{
        "Name"            = $GPU.Name 
        "Driver Version"  = $GPU.DriverVersion
        "Video Processor" = $GPU.VideoProcessor
        "Memory Size"     = $GPU.AdapterRAM
    }
    
    $MemoryInfo = @{
        "Manufacturer"      = $Memory.Manufacturer
        "Model"             = $Memory.PartNumber
        "Total Memory (GB)" = [math]::Floor($TotalMemory / 1GB)
    }

    $DiskInfo = @{
        "Manufacturer" = $Disk.Manufacturer
        "Model"        = $Disk.Model
        "Size"         = [math]::Floor($Disk.Size / 1GB)
    }
    
    $TotalInfo = $ComputerInfo, $OSInfo, $CPUInfo, $GPUInfo, $MemoryInfo, $DiskInfo;    
    
    return $TotalInfo
}
 
function Show-SystemInfo {
 
    $SysInfo = Get-SysInfo

    ForEach ($info in $SysInfo) {
        Write-Output "-----------------------------"
        ForEach ($key in $info.Keys) {
            Write-Output "$key : $($info[$key])"
        }
    }

    $options = @(
        "Yes", "No")

        Write-Host "=== Would you like to export this info in a Json File? ===" -ForegroundColor Cyan
    $choice = Show-Menu -MenuItems $options
    switch ($choice) {
        "Yes" {
            @($SysInfo) | ConvertTo-Json -Depth 10 | Set-Content -Path "$PSScriptRoot\..\logs\sysinfo.json" -Encoding UTF8
            Write-Host "Exported to $PSScriptRoot\logs\sysinfo.json"
            Read-Host "Press Enter to continue"

        }
        "No" { Write-Host "System information not exported." }
    }


}