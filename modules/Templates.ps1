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

    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = $selectedFolder + "\" + $ProjectName

    mkdir $New_Path

    $subfolders = @("src", "datasets", "models", "notebooks", "tests", "config")
    
    foreach ($folder in $subfolders) {
        mkdir $New_Path+"\"+$folder
    }



}


function Start-ComputerVision {
    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if ($selectedFolder) {
        Write-Host "Selected: $selectedFolder" -ForegroundColor Green
    }
    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = $selectedFolder + "\" + $ProjectName

    mkdir $New_Path

    $subfolders = @("data", "annotations", "src", "training", "evalution", "results")
    
    foreach ($folder in $subfolders) {
        mkdir $New_Path+"\"+$folder
    }
    
}

function Start-CPPRobotics {
    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if ($selectedFolder) {
        Write-Host "Selected: $selectedFolder" -ForegroundColor Green
    }
    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = $selectedFolder + "\" + $ProjectName

    mkdir $New_Path

    $subfolders = @("src", "include", "build", "tests", "docs", "config")
    
    foreach ($folder in $subfolders) {
        mkdir $New_Path+"\"+$folder
    }
    


}

function Start-ResearchProject {
    $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
    if ($selectedFolder) {
        Write-Host "Selected: $selectedFolder" -ForegroundColor Green
    }
    $ProjectName = Read-Host "Please enter the name of your Project: "
    $New_Path = $selectedFolder + "\" + $ProjectName

    mkdir $New_Path

    $subfolders = @("experiments", "literature", "data", "results", "reports")
    
    foreach ($folder in $subfolders) {
        mkdir $New_Path+"\"+$folder
    }
    

    
}