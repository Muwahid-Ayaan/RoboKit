# Get-Version -Name "PowerShell"
Import-Module "$PSScriptRoot\..\modules\Version.ps1"
Import-Module "$PSScriptRoot\..\modules\SysInfo.ps1"
Import-module "$PSScriptRoot\..\modules\PythonInfo.ps1"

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


$GoForward = $true

$PythonInfo = Detect-Python

if ($PythonInfo["Python Available"]) {
    Write-Host "Python is available."
    Write-Host "Python Version: $($PythonInfo["Python Version"])"
    Write-Host "Python Path: $($PythonInfo["Python Path"])"

    if ($PythonInfo["Pip Available"]) {
        Write-Host "Pip is available."
        Write-Host "Pip Version: $($PythonInfo["Pip Version"])"
    } else {
        Write-Host "Error Message: $($PythonInfo["Error Message"])"
        $GoForward = $false
    }
} else {
    Write-Host "Python is not available."
    Write-Host "Error Message: $($PythonInfo["Error Message"])"
    $GoForward = $false
}


if ($GoForward -eq $false) {
    Write-Host "Please install Python and/or Pip before proceeding."
    exit
} 


