param (
    [String] $Letter
)

$disk = Get-Partition -DriveLetter $Letter | Get-Disk

$guidstr = $disk.SerialNumber.Trim()

$_title = $Host.UI.RawUI.WindowTitle
$Host.UI.RawUI.WindowTitle = $guidstr

$StatsFile = "$env:TEMP\$guidstr.json"
$LogFile   = "$env:TEMP\$guidstr.log"

& "$PSScriptRoot\stressdisk.exe" `
    '-logfile' $LogFile `
    '-statsfile' $StatsFile `
    '-duration' '8h' `
    'run' "$Letter`:" `

Remove-Item $StatsFile -Force
Remove-Item $LogFile   -Force

$Host.UI.RawUI.WindowTitle = $_title

