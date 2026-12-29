function Get-CUDA {
    $CUDAInfo = @{
        "CUDA" = $false
        "GPU"  = $false
        "GPU Version" = $null
        "Error Message" = ""
        "Success Message" = ""
    }

    $CUDAInfo["GPU"] = [bool](Get-CimInstance Win32_VideoController | Where-Object { $_.Name -match "NVIDIA" })

    if ($CUDAInfo["GPU"]) {
        
        $CUDAInfo["Success Message"] += "NVIDIA GPU detected.`n"
        $nvidiaSmi = Get-Command "nvidia-smi" -ErrorAction SilentlyContinue
        if ($nvidiaSmi) {
            $smiOutput = & nvidia-smi
            $driverMatch = $smiOutput | Select-String -Pattern "Driver Version:\s*([\d\.]+)\s+CUDA Version:\s*([\d\.]+)"
            if ($driverMatch) {
                $CUDAInfo["GPU Version"] = $driverMatch.Matches[0].Groups[1].Value
                 $maxCuda = $driverMatch.Matches[0].Groups[2].Value
                $CUDAInfo["Success Message"] += "NVIDIA Driver $($CUDAInfo['GPU Version']) found (Supports up to CUDA $maxCuda).`n"
            }
        } else {
            $CUDAInfo["Error Message"] += "nvidia-smi: Not found (NVIDIA driver may be missing or corrupted).`n"
        }

        $nvcc = Get-Command "nvcc" -ErrorAction SilentlyContinue
        if ($nvcc) {
            $nvccOutput = & nvcc --version
            $releaseMatch = $nvccOutput | Select-String -Pattern "release\s+([\d\.]+)"
            if ($releaseMatch) {
                $CUDAInfo["CUDA"] = $true
                $toolkitVersion = $releaseMatch.Matches[0].Groups[1].Value
                $CUDAInfo["Success Message"] += "CUDA Toolkit $toolkitVersion detected.`n"
            }
        } else {
            $CUDAInfo["Error Message"] += "CUDA Toolkit (nvcc): Not found in PATH.`n"

            $cudaEnvVars = Get-ChildItem Env: | Where-Object { $_.Name -like "CUDA_PATH*" }
            if (-not $cudaEnvVars -and (Test-Path "C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA")) {
                $versions = Get-ChildItem "C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA" -Directory | Select-Object -ExpandProperty Name
                if ($versions) {
                    $CUDAInfo["Error Message"] += "CUDA Folders Found (Not in PATH, Add them to Path): $($versions -join ', ')`n"
                }
            }
        }
    } else {
        $CUDAInfo["Error Message"] += "NVIDIA GPU not Detected."
    }

    $CUDAInfo["Error Message"] = $CUDAInfo["Error Message"].TrimEnd()
        $CUDAInfo["Success Message"] = $CUDAInfo["Success Message"].TrimEnd()

    return $CUDAInfo
}

function Get-CUDAMessages{

 $CUDAInfo = Get-CUDA
 
 if($CUDAInfo["GPU Version"]){
    Write-Host "NVIDIA Driver Version: $($CUDAInfo["GPU Version"])"
}

 if ($CUDAInfo["Success Message"].Length -ne 0) {
        Write-Host "==============================" -ForegroundColor Green
        Write-Host $CUDAInfo["Success Message"].Trim() -ForegroundColor Green
        Write-Host "==============================" -ForegroundColor Green
    }

    if ($CUDAInfo["Error Message"].Length -ne 0) {
        Write-Host "==============================" -ForegroundColor Red
        Write-Host $CUDAInfo["Error Message"].Trim() -ForegroundColor Red
        Write-Host "==============================" -ForegroundColor Red
    }



}