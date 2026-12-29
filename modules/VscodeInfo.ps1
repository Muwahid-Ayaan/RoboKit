function Get-VSCode {
    $VSCodeInfo = @{
        "Installed"= $false
        "Version"= $null
        "Path"= $null
        "InPath"= $false
        "Success Message" = ""
        "Error Message" = ""
    }

    $codeCmd = Get-Command "code" -ErrorAction SilentlyContinue
    if ($codeCmd) {
        $VSCodeInfo["Installed"] = $true
        $VSCodeInfo["InPath"] = $true
        $VSCodeInfo["Path"] = $codeCmd.Source
        
        $versionOutput = & code --version 2>$null
        if ($versionOutput) {
            $VSCodeInfo["Version"] = $versionOutput[0]
        }
                $VSCodeInfo["Success Message"] += "VS Code is installed and available in System PATH.`n"

    } else {
        $possiblePaths = @(
            "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd",
            "$env:ProgramFiles\Microsoft VS Code\bin\code.cmd",
            "${env:ProgramFiles(x86)}\Microsoft VS Code\bin\code.cmd"
        )

        foreach ($path in $possiblePaths) {
            if (Test-Path $path) {
                $VSCodeInfo["Installed"] = $true
                $VSCodeInfo["Path"] = $path
                $VSCodeInfo["Error Message"] += "VS Code is installed at '$path', but 'code' is not in PATH.`n"

                $versionOutput = & $path --version 2>$null
                if ($versionOutput) {
                    $VSCodeInfo["Version"] = $versionOutput[0]
                }
                break
            }
        }
    }

    if (-not $VSCodeInfo["Installed"]) {
        $VSCodeInfo["Error Message"] += "VS Code not detected."
    }
    $VSCodeInfo["Success Message"] = $VSCodeInfo["Success Message"].TrimEnd()

    $VSCodeInfo["Error Message"] = $VSCodeInfo["Error Message"].TrimEnd()
    return $VSCodeInfo
}


function Get-VSMessages{
    $VSCodeInfo = Get-VSCode

    if ($VSCodeInfo["Installed"]) {

        Write-Host "VSCode Version: $($VSCodeInfo["Version"])"
        if($VSCodeInfo["Path"]){
        Write-Host "VsCode Path: $($VSCodeInfo["Path"])"}

    } 
    
if ($VSCodeInfo["Success Message"].Length -ne 0){
        Write-host "==============================" -ForegroundColor Green
        Write-Host $VSCodeInfo["Success Message"].trim() -ForegroundColor Green
        Write-host "==============================" -ForegroundColor Green

    }
    if ($VSCodeInfo["Error Message"].Length -ne 0){
        Write-host "==============================" -ForegroundColor Red
        Write-Host $VSCodeInfo["Error Message"] -ForegroundColor Red
        Write-host "==============================" -ForegroundColor Red

    }
    
}