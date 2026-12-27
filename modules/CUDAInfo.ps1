
function Get-CUDA{
 $CUDAInfo = @{
    "CUDA" = $false
    "GPU" = $false
    "Error Messages" = ""
}

    $CUDAInfo["GPU"] = [bool](Get-CimInstance Win32_VideoController | Select-Object Name | Where-Object {$_ -match "NVIDIA"})



}

