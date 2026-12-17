param (
    [String] $Letter
)

$disk = Get-Partition -DriveLetter $Letter | Get-Disk

$guidstr = $disk.SerialNumber.Trim()

$StatsFile = "$env:TEMP\$guidstr.json"

& "$PSScriptRoot\stressdisk.exe" `
    '-statsfile' $StatsFile `
    'run' "$Letter`:" `

Remove-Item $StatsFile -Force

