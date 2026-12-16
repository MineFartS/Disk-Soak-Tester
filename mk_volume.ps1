param(
    [int32] $Number,
    [String] $Letter
)

$Disk = Get-Disk -Number $Number

if ($Disk.PartitionStyle -ne 'RAW') {
    Clear-Disk `
        -Number $Number `
        -RemoveData `
        -RemoveOEM `
        -Confirm:$false `
        -Verbose
}

Initialize-Disk `
    -Number $Number `
    -PartitionStyle GPT `
    -Verbose
    
$part = New-Partition `
    -DiskNumber $Number `
    -DriveLetter $Letter `
    -UseMaximumSize `
    -Verbose

$part | Format-Volume `
    -FileSystem NTFS `
    -Verbose `
    -Confirm:$false
        
