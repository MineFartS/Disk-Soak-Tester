param (
    [String] $Letter
)

$disk = Get-Partition -DriveLetter $Letter | Get-Disk

$guidstr = $disk.SerialNumber.Trim()

$_title = $Host.UI.RawUI.WindowTitle
$Host.UI.RawUI.WindowTitle = $guidstr

$StatsFile = "$env:TEMP\$guidstr.json"

& "$PSScriptRoot\stressdisk.exe" `
    '-statsfile' $StatsFile `
    'run' "$Letter`:" `

Remove-Item $StatsFile -Force

$Host.UI.RawUI.WindowTitle = $_title

