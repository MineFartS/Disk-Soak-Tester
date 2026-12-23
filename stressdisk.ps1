param (
    [String] $Letter
)

$partition = Get-Partition -DriveLetter $Letter
$disk      = $partition | Get-Disk
$volume    = $partition | Get-Volume

$guidstr = $disk.SerialNumber.Trim()

$_title = $Host.UI.RawUI.WindowTitle
$Host.UI.RawUI.WindowTitle = $guidstr

$StatsFile = "$env:TEMP\$guidstr.json"
$LogFile   = "$env:TEMP\$guidstr.log"

$minutes = ($volume.Size / 100GB) * 20
$minutes = [math]::Round($minutes)

& "$PSScriptRoot\stressdisk.exe" `
    '-logfile' $LogFile `
    '-statsfile' $StatsFile `
    '-duration' "$minutes`m" `
    'run' "$Letter`:" `

Remove-Item $StatsFile -Force
Remove-Item $LogFile   -Force

$Host.UI.RawUI.WindowTitle = $_title

