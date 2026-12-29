function Get-Python{
    $PythonInfo = @{
        "Python" = $false
        "Python Version" = $null
        "Python Path" = $null
        "Python Executable" = $false
        "Pip" = $false
        "Pip Version" = $null
        "Error Message" = ""
        "Success Message" = ""
        "Exit Executable" = $false

    }

    $pythonExe = Get-Command python -All -ErrorAction SilentlyContinue |
    Where-Object { $_.Version.Major -gt 0 } |
    Select-Object -ExpandProperty Source -First 1

if ($pythonExe -and ((& $pythonExe --version 2>&1) -match '^Python\s+[1-9]\d*\.\d+')) {
        $PythonInfo["Python"] = $true
        $PythonInfo["Python Version"] = (python --version 2>&1).Trim()
        $PythonInfo["Python Path"] = where.exe python
        $PythonInfo["Success Message"] += "Python is installed and is in System Path `n"
    } else {
        $PythonInfo["Error Message"] = "Python is not installed or not found in the system PATH."
    }

    if ($PythonInfo["Python"]) {
        if (Get-Command pip -ErrorAction SilentlyContinue) {
            $PythonInfo["Pip"] = $true
            $PythonInfo["Pip Version"] = (pip --version 2>&1).Trim()
                $PythonInfo["Success Message"] += "PIP is installed and is in System Path `n"

        } else {
            $PythonInfo["Error Message"] += " Pip is not installed or not found in the system PATH."

        }
    }
    return $PythonInfo
}

function Get-PyMessages{
    $PythonInfo = Get-Python

    if ($PythonInfo["Python"]) {
        Write-Host "Python is available."
        Write-Host "Python Version: $($PythonInfo["Python Version"])"
        Write-Host "Python Path: $($PythonInfo["Python Path"])"

        if ($PythonInfo["Pip"]) {
            Write-Host "Pip is available."
            Write-Host "Pip Version: $($PythonInfo["Pip Version"])"
        } 
    } 
    
    if ($PythonInfo["Success Message"].Length -ne 0){
        Write-host "==============================" -ForegroundColor Green
        Write-Host $PythonInfo["Success Message"].trim() -ForegroundColor Green
        Write-host "==============================" -ForegroundColor Green

    }
    if ($PythonInfo["Error Message"].Length -ne 0){
        Write-host "==============================" -ForegroundColor Red
        Write-Host $PythonInfo["Error Message"] -ForegroundColor Red
        Write-host "==============================" -ForegroundColor Red

    }


}
