function Get-Cmake{
    $CmakeInfo = @{
        "Cmake" = $false
        "Cmake version" = $null
        "Error Message" = ""
    }

    $CmakeInfo["Cmake"] = [bool](Get-Command "cmake" -ErrorAction SilentlyContinue)
    
    if ($CmakeInfo["Cmake"]){
        $CmakeInfo["Cmake version"] = cmake --version 2>&1
    }else{
        $CmakeInfo["Error Message"] = "Cmake is not installed/Detected"
    }

    return $CmakeInfo
}