function Get-CUDA {
    $CUDAInfo = @{
        "CUDA" = $false
        "GPU"  = $false
        "GPU Version" = $null
        "Error Messages" = ""
    }

    $CUDAInfo["GPU"] = [bool](Get-CimInstance Win32_VideoController | Where-Object { $_.Name -match "NVIDIA" })

    if ($CUDAInfo["GPU"]) {
        $nvidiaSmi = Get-Command "nvidia-smi" -ErrorAction SilentlyContinue
        if ($nvidiaSmi) {
            $smiOutput = & nvidia-smi
            $driverMatch = $smiOutput | Select-String -Pattern "Driver Version:\s*([\d\.]+)\s+CUDA Version:\s*([\d\.]+)"
            if ($driverMatch) {
                $CUDAInfo["GPU Version"] = $driverMatch.Matches[0].Groups[1].Value
            }
        } else {
            $CUDAInfo["Error Messages"] += "nvidia-smi: Not found (NVIDIA driver may be missing or corrupted).`n"
        }

        $nvcc = Get-Command "nvcc" -ErrorAction SilentlyContinue
        if ($nvcc) {
            $nvccOutput = & nvcc --version
            $releaseMatch = $nvccOutput | Select-String -Pattern "release\s+([\d\.]+)"
            if ($releaseMatch) {
                $CUDAInfo["CUDA"] = $true
            }
        } else {
            $CUDAInfo["Error Messages"] += "CUDA Toolkit (nvcc): Not found in PATH.`n"

            $cudaEnvVars = Get-ChildItem Env: | Where-Object { $_.Name -like "CUDA_PATH*" }
            if (-not $cudaEnvVars -and (Test-Path "C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA")) {
                $versions = Get-ChildItem "C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA" -Directory | Select-Object -ExpandProperty Name
                if ($versions) {
                    $CUDAInfo["Error Messages"] += "CUDA Folders Found (Not in PATH, Add them to Path): $($versions -join ', ')`n"
                }
            }
        }
    } else {
        $CUDAInfo["Error Messages"] += "NVIDIA GPU not Detected."
    }

    $CUDAInfo["Error Messages"] = $CUDAInfo["Error Messages"].TrimEnd()
    return $CUDAInfo
}
