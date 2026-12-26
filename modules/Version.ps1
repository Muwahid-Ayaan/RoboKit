function Get-Version {
    $PowerShellVersion = $PSVersionTable.PSVersion

    return $PowerShellVersion.toString()
}