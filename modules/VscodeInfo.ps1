function Get-VSCode {
    $VSCodeInfo = @{
        "Installed"= $false
        "Version"= $null
        "Path"= $null
        "InPath"= $false
        "Error Messages" = ""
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
                $VSCodeInfo["Error Messages"] += "VS Code is installed at '$path', but 'code' is not in PATH.`n"

                $versionOutput = & $path --version 2>$null
                if ($versionOutput) {
                    $VSCodeInfo["Version"] = $versionOutput[0]
                }
                break
            }
        }
    }

    if (-not $VSCodeInfo["Installed"]) {
        $VSCodeInfo["Error Messages"] += "VS Code not detected."
    }

    $VSCodeInfo["Error Messages"] = $VSCodeInfo["Error Messages"].TrimEnd()
    return $VSCodeInfo
}
