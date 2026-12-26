# Get-Version -Name "PowerShell"
Import-Module "$PSScriptRoot\..\modules\Version.ps1"
Import-Module "$PSScriptRoot\..\modules\SysInfo.ps1"


$PowerShellVersion = Get-Version


if ([double]($PowerShellVersion[0..2] -join '') -lt 7.0) {
    Write-Host "PowerShell version is less than 7.0. Please upgrade to the latest version."
    exit
} else {
    Write-Host "PowerShell version is up to date"
}

$SysInfo = Get-SysInfo

ForEach ($info in $SysInfo) {
    Write-Output "-----------------------------"
    ForEach ($key in $info.Keys) {
        Write-Output "$key : $($info[$key])"
    }
}


$UserInput = Read-Host -Prompt "Would you like to export this info in a Json File? (Y/N)"

if ($UserInput.toUpper() -eq "Y") {
    @($SysInfo) | ConvertTo-Json -Depth 10 | Set-Content -Path "$PSScriptRoot\..\logs\sysinfo.json" -Encoding UTF8
    Write-Host "Exported to $PSScriptRoot\logs\sysinfo.json"
} else {
    Write-Host "System information not exported."
}



# function Detect-Python{
#     $PythonInfo = @{
#         "Python Available" = $false
#         "Python Version" = $null
#         "Python Path" = $null
#         "Pip Available" = $false
#         "Pip Version" = $null
#         "Error Message" = ""
#     }

#     if (Get-Command python -ErrorAction SilentlyContinue) {
#         $PythonInfo["Python Available"] = $true
#         $PythonInfo["Python Version"] = (python).Trim()
#         $PythonInfo["Python Path"] = where.exe python
#     } else {
#         $PythonInfo["Error Message"] = "Python is not installed or not found in the system PATH."
#     }
#     $PythonInfo["Python Available"] = [bool](Get-Command python -ErrorAction SilentlyContinue)
# }