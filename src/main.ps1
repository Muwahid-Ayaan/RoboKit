# Get-Version -Name "PowerShell"
Import-Module "$PSScriptRoot\..\lib\PSMenu"
Import-Module "$PSScriptRoot\..\modules\Version.ps1"
Import-Module "$PSScriptRoot\..\modules\SysInfo.ps1"
Import-module "$PSScriptRoot\..\modules\PythonInfo.ps1"
Import-module "$PSScriptRoot\..\modules\C++Info.ps1"
Import-module "$PSScriptRoot\..\modules\CmakeInfo.ps1"
Import-module "$PSScriptRoot\..\modules\GitInfo.ps1"
Import-module "$PSScriptRoot\..\modules\CUDAInfo.ps1"
Import-module "$PSScriptRoot\..\modules\VscodeInfo.ps1"
Import-module "$PSScriptRoot\..\modules\Templates.ps1"

# $PowerShellVersion = Get-Version


# if ([double]($PowerShellVersion[0..2] -join '') -lt 7.0) {
#     Write-Host "PowerShell version is less than 7.0. Please upgrade to the latest version."
#     exit
# } else {
#     Write-Host "PowerShell version is up to date"
# }

# $SysInfo = Get-SysInfo

# ForEach ($info in $SysInfo) {
#     Write-Output "-----------------------------"
#     ForEach ($key in $info.Keys) {
#         Write-Output "$key : $($info[$key])"
#     }
# }


# $UserInput = Read-Host -Prompt "Would you like to export this info in a Json File? (Y/N)"

# if ($UserInput.toUpper() -eq "Y") {
#     @($SysInfo) | ConvertTo-Json -Depth 10 | Set-Content -Path "$PSScriptRoot\..\logs\sysinfo.json" -Encoding UTF8
#     Write-Host "Exported to $PSScriptRoot\logs\sysinfo.json"
# } else {
#     Write-Host "System information not exported."
# }


# $GoForward = @{
#     "Python" = $true,""
#     "Pip" = $true,""
#     "C++" = $true,""
#     "CMake" = $true,""
#     "Git" = $true,""
#     "CUDA" = $true,""
#     "Visual Studio" = $true,""
#     "Ros2" = $true,""
# }

# $PythonInfo = Get-Python

# if ($PythonInfo["Python"]) {
#     Write-Host "Python is available."
#     Write-Host "Python Version: $($PythonInfo["Python Version"])"
#     Write-Host "Python Path: $($PythonInfo["Python Path"])"

#     if ($PythonInfo["Pip"]) {
#         Write-Host "Pip is available."
#         Write-Host "Pip Version: $($PythonInfo["Pip Version"])"
#     } else {
#         $GoForward["Pip"][0] = $false
#         $GoForward["Pip"][1] += "$($PythonInfo["Error Message"])"
#     }
# } else {
#     $GoForward["Python"][1] += "$($PythonInfo["Error Message"])"
#     $GoForward["Python"][0] = $false
# }

# $ContinueCode = $True
# foreach ($key in $GoForward.Keys) {
#     if ($GoForward[$key][0] -eq $false) {
#         $ContinueCode = $false
#         Write-Host "Error Message: $($GoForward[$key][1])"
#     } 
# }


# if ($ContinueCode -ne $True){
#     Write-Host "Please fix the previous errors to continue with execution."
#     exit
# }


# Import-Module "$PSScriptRoot\..\lib\PSMenu" -Force

# $options = @(
#     "Python AI/ML",
#     "Computer Vision",
#     "C++ Robotics",
#     "Research Project",
#     "Exit"
# )

# do{
# Clear-Host
# Write-Host "=== RoboKit Setup Wizard ===" -ForegroundColor Cyan
# $choice = Show-Menu -MenuItems $options

# switch ($choice) {
#     "Python AI/ML"  { Start-AIML }
#     "Computer Vision" { Start-ComputerVision }
#     "C++ Robotics" { Start-CPPRobotics }
#     "Research Project" {Start-ResearchProject}
#     "Exit" { exit }
# }

# Read-Host "Press Enter to continue."
# } while ($true) 

