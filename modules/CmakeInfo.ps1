function Get-Cmake{
    $CmakeInfo = @{
        "Cmake" = $false
        "Cmake version" = $null
        "Error Message" = ""
        "Success Message"=""
    }

    $CmakeInfo["Cmake"] = [bool](Get-Command "cmake" -ErrorAction SilentlyContinue)
    
    if ($CmakeInfo["Cmake"]){
        $CmakeInfo["Cmake version"] = cmake --version 2>&1
        $CmakeInfo["Success Message"] = "Cmake found in PATH!"
    }else{
        $CmakeInfo["Error Message"] = "Cmake is not installed/Detected"
    }

    return $CmakeInfo
}

function Get-CmakeMessages{
    $CmakeInfo = Get-Cmake
    if($CmakeInfo["Cmake"]){
    Write-Host "Cmake Version: $($CmakeInfo["Cmake version"])"
}

 if ($CmakeInfo["Success Message"].Length -ne 0) {
        Write-Host "==============================" -ForegroundColor Green
        Write-Host $CmakeInfo["Success Message"].Trim() -ForegroundColor Green
        Write-Host "==============================" -ForegroundColor Green
    }

    if ($CmakeInfo["Error Message"].Length -ne 0) {
        Write-Host "==============================" -ForegroundColor Red
        Write-Host $CmakeInfo["Error Message"].Trim() -ForegroundColor Red
        Write-Host "==============================" -ForegroundColor Red
    }
}