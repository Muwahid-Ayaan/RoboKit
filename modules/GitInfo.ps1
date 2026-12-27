function Get-Git{
    $GitInfo = @{
        "Git" = $false
        "Git version" = $null
        "Error Message" = ""
    }

    $GitInfo["Git"] = [bool](Get-Command "git" -ErrorAction SilentlyContinue)
    
    if ($GitInfo["Git"]){
        $GitInfo["Git version"] = (git --version -replace "git version", "").trim()2>&1
    }
    else{
        $GitInfo["Error Message"] = "Git is not installed/Detected"
    }

    return $GitInfo
}

 