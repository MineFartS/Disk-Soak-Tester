param (
    [String] $Letter
)

$guidstr = [guid]::NewGuid().ToString("N")

$StatsFile = "$env:TEMP\$guidstr.json"

& "$PSScriptRoot\stressdisk.exe" `
    '-statsfile' $StatsFile `
    'run' "$Letter`:" `

Remove-Item $StatsFile -Force

