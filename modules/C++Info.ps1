function Get-CPP{


$CPPInfo = @{
    "MSVC" = $false
    "MSVC version" = $null
    "Clang" = $false
    "Clang version" = $null
    "GCC" = $false
    "GCC version" = $null
    "Preferred"    = $null
    "Error Message" = ""
}
$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
    $clCmd   = Get-Command "cl" -ErrorAction SilentlyContinue

    if ($clCmd) {
        $CPPInfo["MSVC"] = $true
        $clOut = (& $clCmd.Source 2>&1) | Out-String
        if ($clOut -match "Version (\d+\.\d+\.\d+)") {
            $CPPInfo["MSVC version"] = $matches[1]
        }
    } elseif (Test-Path $vswhere) {
        $vsPath = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
        if ($vsPath) {
            $CPPInfo["MSVC"] = $true
            $clExe = Get-ChildItem -Path "$vsPath\VC\Tools\MSVC\*\bin\Hostx64\x64\cl.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($clExe) {
                $CPPInfo["MSVC version"] = $clExe.Directory.Parent.Parent.Parent.Name
            }
        }
    }

    $clangCmd = Get-Command "clang++" -ErrorAction SilentlyContinue
    if ($clangCmd) {
        $CPPInfo["Clang"] = $true
        $clangOut = (& $clangCmd.Source --version 2>&1) | Out-String
        if ($clangOut -match "version (\d+\.\d+\.\d+)") {
            $CPPInfo["Clang version"] = $matches[1]
        }
    }

    $gccCmd = Get-Command "g++" -ErrorAction SilentlyContinue
    if ($gccCmd) {
        $CPPInfo["GCC"] = $true
        $gccVer = ((& $gccCmd.Source -dumpversion 2>&1) | Out-String).Trim()
        if ($gccVer -match "(\d+(\.\d+)+)") {
            $CPPInfo["GCC version"] = $matches[1]
        }
    }

    if ($CPPInfo["MSVC"]) {
        $CPPInfo["Preferred"] = "MSVC"
    } elseif ($CPPInfo["Clang"]) {
        $CPPInfo["Preferred"] = "Clang"
    } elseif ($CPPInfo["GCC"]) {
        $CPPInfo["Preferred"] = "GCC"
    }else{
        $CPPInfo["Error Message"] = "No C++ Compiler Detected, Please install a C++ Compiler"
    }

    return $CPPInfo
}