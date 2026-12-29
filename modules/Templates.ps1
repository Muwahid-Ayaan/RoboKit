Import-module "$PSScriptRoot\..\modules\PythonInfo.ps1" -Force
Import-module "$PSScriptRoot\..\modules\C++Info.ps1" -Force
Import-module "$PSScriptRoot\..\modules\CmakeInfo.ps1" -Force
Import-module "$PSScriptRoot\..\modules\GitInfo.ps1" -Force
Import-module "$PSScriptRoot\..\modules\CUDAInfo.ps1" -Force
Import-module "$PSScriptRoot\..\modules\VscodeInfo.ps1" -Force

function Select-Folder {
    param([string]$Description = "Select a folder")

    Add-Type -AssemblyName System.Windows.Forms
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $dialog.Description = $Description
    $dialog.UseDescriptionForTitle = $true

    $owner = New-Object System.Windows.Forms.Form -Property @{ TopMost = $true }
    
    if ($dialog.ShowDialog($owner) -eq [System.Windows.Forms.DialogResult]::OK) {
        return $dialog.SelectedPath
    }
    return $null
}

function Start-AIML {


    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if (-not $selectedFolder) {
        return
    }

    $ProjectName = (Read-Host "Please enter the name of your Project: ").trim()
    $New_Path = "$selectedFolder\$ProjectName"

    mkdir $New_Path -ErrorAction SilentlyContinue

    $subfolders = @("src", "datasets", "models", "notebooks", "tests", "config")
    
    foreach ($folder in $subfolders) {

        $Success = [bool](mkdir "$New_Path\$folder"  -ErrorAction SilentlyContinue)  

        if ($Success){
            Write-Host "Folder made $($folder)"
        }
        else{
            Write-Host "Files NOT created or already exist"
        }
    }
    Write-Host "==================="
    Get-PyMessages
    Get-VSMessages
    Get-GitMessages
    Read-Host "Press enter to Continue"
}


function Start-ComputerVision {
    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if ($selectedFolder) {
        Write-Host "Selected: $selectedFolder" -ForegroundColor Green
    }
    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = "$selectedFolder\$ProjectName"

    mkdir $New_Path  -ErrorAction SilentlyContinue

    $subfolders = @("data", "annotations", "src", "training", "evalution", "results")
    
    foreach ($folder in $subfolders) {

        $Success = [bool](mkdir "$New_Path\$folder"  -ErrorAction SilentlyContinue)  
        if ($Success){
            Write-Host "Folder made $($folder)"
        }
        else{
            Write-Host "Files NOT created or already exist"
        }
    }
    Write-Host "==================="
    Get-PyMessages
    Get-VSMessages
    Get-GitMessages
    Read-Host "Press enter to Continue"
}

function Start-CPPRobotics {
    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if ($selectedFolder) {
        Write-Host "Selected: $selectedFolder" -ForegroundColor Green
    }
    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = "$selectedFolder\$ProjectName"

    mkdir $New_Path -ErrorAction SilentlyContinue

    $subfolders = @("src", "include", "build", "tests", "docs", "config")
    
    foreach ($folder in $subfolders) {

        $Success = [bool](mkdir "$New_Path\$folder"  -ErrorAction SilentlyContinue)  
        if ($Success){
            Write-Host "Folder made $($folder)"
        }
        else{
            Write-Host "Files NOT created or already exist"
        }
    }
    Write-Host "==================="
        Get-CPPMessages
        Get-VSMessages
        Get-GitMessages
        Get-CmakeMessages
        Read-Host "Press enter to Continue"

    


}

function Start-ResearchProject {
    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if ($selectedFolder) {
        Write-Host "Selected: $selectedFolder" -ForegroundColor Green
    }
    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = "$selectedFolder\$ProjectName"

    mkdir $New_Path  -ErrorAction SilentlyContinue

    $subfolders = @("experiments", "literature", "data", "results", "reports")
    
    foreach ($folder in $subfolders) {

        $Success = [bool](mkdir "$New_Path\$folder"  -ErrorAction SilentlyContinue)  
        if ($Success){
            Write-Host "Folder made $($folder)"
        }
        else{
            Write-Host "Files NOT created or already exist"
        }
    }
    

    
}


