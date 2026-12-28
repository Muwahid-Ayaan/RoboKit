# Get-Version -Name "PowerShell"
Import-Module "$PSScriptRoot\..\lib\PSMenu" -Force
Import-Module "$PSScriptRoot\..\modules\SysInfo.ps1" -Force 
Import-module "$PSScriptRoot\..\modules\Templates.ps1" -Force

# $PowerShellVersion = Get-Version


# if ([double]($PowerShellVersion[0..2] -join '') -lt 7.0) {
#     Write-Host "PowerShell version is less than 7.0. Please upgrade to the latest version."
#     exit
# } else {
#     Write-Host "PowerShell version is up to date"
# }





$options = @(
    "Python AI/ML",
    "Computer Vision",
    "C++ Robotics",
    "Research Project",
    "View System Info",
    "Exit"
)

do {
    Clear-Host
    Write-Host "=== RoboKit Setup Wizard ===" -ForegroundColor Cyan
    $choice = Show-Menu -MenuItems $options

    switch ($choice) {
        "Python AI/ML" { Start-AIML }
        "Computer Vision" { Start-ComputerVision }
        "C++ Robotics" { Start-CPPRobotics }
        "Research Project" { Start-ResearchProject }
        "View System Info" { Show-SystemInfo }
        "Exit" { exit }
    }

} while ($true) 

