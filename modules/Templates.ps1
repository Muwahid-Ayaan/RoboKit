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

function Start-AIML{
$selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
if ($selectedFolder) {
    Write-Host "Selected: $selectedFolder" -ForegroundColor Green
}



}


function Start-ComputerVision{
$selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
if ($selectedFolder) {
    Write-Host "Selected: $selectedFolder" -ForegroundColor Green
}

}

function Start-CPPRobotics{
 $selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
if ($selectedFolder) {
    Write-Host "Selected: $selectedFolder" -ForegroundColor Green
}



}

function Start-ResearchProject{
$selectedFolder = Select-Folder -Description "Select your RoboKit workspace folder"
if ($selectedFolder) {
    Write-Host "Selected: $selectedFolder" -ForegroundColor Green
}


    
}