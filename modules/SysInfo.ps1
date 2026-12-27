function Get-SysInfo{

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
        "Model" = $Computer.Model
    }
    $OSInfo = @{        
        "Name" = $OS.Caption
        "Version" = $OS.Version
        "Build Number" = $OS.BuildNumber
    }

    $CPUInfo = @{
        "Name" = $CPU.Name
        "Manufacturer" = $CPU.Manufacturer 
        "Number Of Cores" = $CPU.NumberOfCores
        "Number Of Logical Processors" = $CPU.NumberOfLogicalProcessors
        "MaxClock Speed" = $CPU.MaxClockSpeed
    }
    $GPUInfo = @{
        "Name" = $GPU.Name 
        "Driver Version" = $GPU.DriverVersion
        "Video Processor" = $GPU.VideoProcessor
        "Memory Size" = $GPU.AdapterRAM
    }
    
    $MemoryInfo = @{
        "Manufacturer" = $Memory.Manufacturer
        "Model" = $Memory.PartNumber
        "Total Memory (GB)" = [math]::Floor($TotalMemory/1GB)
    }

    $DiskInfo = @{
        "Manufacturer" = $Disk.Manufacturer
        "Model" = $Disk.Model
        "Size" = [math]::Floor($Disk.Size/1GB)
    }
    
    $TotalInfo = $ComputerInfo, $OSInfo, $CPUInfo, $GPUInfo, $MemoryInfo, $DiskInfo;    
    
    return $TotalInfo
 }
 
 
