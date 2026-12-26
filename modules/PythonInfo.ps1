function Detect-Python{
    $PythonInfo = @{
        "Python Available" = $false
        "Python Version" = $null
        "Python Path" = $null
        "Python Executable" = $false
        "Pip Available" = $false
        "Pip Version" = $null
        "Error Message" = ""
        "Exit Executable" = $false

    }

    if (Get-Command python -ErrorAction SilentlyContinue) {
        $PythonInfo["Python Available"] = $true
        $PythonInfo["Python Version"] = (python --version 2>&1).Trim()
        $PythonInfo["Python Path"] = where.exe python
    } else {
        $PythonInfo["Error Message"] = "Python is not installed or not found in the system PATH."
    }
    $PythonInfo["Python Available"] = [bool](Get-Command python -ErrorAction SilentlyContinue)

    if ($PythonInfo["Python Available"]) {
        if (Get-Command pip -ErrorAction SilentlyContinue) {
            $PythonInfo["Pip Available"] = $true
            $PythonInfo["Pip Version"] = (pip --version 2>&1).Trim()
        } else {
            $PythonInfo["Error Message"] += " Pip is not installed or not found in the system PATH."
        }
    }
}

