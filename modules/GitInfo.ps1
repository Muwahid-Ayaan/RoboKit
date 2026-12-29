function Get-Git{
    $GitInfo = @{
        "Git" = $false
        "Git version" = ""
        "Error Message" = ""
        "Success Message" = ""
    }

    $GitInfo["Git"] = [bool](Get-Command "git" -ErrorAction SilentlyContinue)
    
    if ($GitInfo["Git"]){
        $GitInfo["Git version"] = ((git --version 2>&1) -replace "git version", "").trim()
        $GitInfo["Success Message"] = "Git was found in PATH."
    }
    else{
        $GitInfo["Error Message"] = "Git is not installed/Detected"
    }

    return $GitInfo
}

 

function Get-GitMessages{
    $GitInfo = Get-Git

    if($GitInfo["Git version"]){
        Write-Host "Git Version: $($GitInfo["Git version"])"
    }

    if ($GitInfo["Success Message"].Length -ne 0){
        Write-host "==============================" -ForegroundColor Green
        Write-Host $GitInfo["Success Message"].trim() -ForegroundColor Green
        Write-host "==============================" -ForegroundColor Green

    }
    if ($GitInfo["Error Message"].Length -ne 0){
        Write-host "==============================" -ForegroundColor Red
        Write-Host $GitInfo["Error Message"] -ForegroundColor Red
        Write-host "==============================" -ForegroundColor Red

    }
}