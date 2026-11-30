
while ($true) {

    Clear-Host

    Get-Disk | Where-Object Number -ne 0 | Format-Table -AutoSize

    $Number = Read-Host "Number"

    Clear-Host

    try {
        Clear-Disk `
            -Number $Number `
            -RemoveData `
            -RemoveOEM `
            -Confirm:$false `
            -Verbose `
            -ErrorAction Stop
        Write-Host "Disk $Number Cleared Successfully" -ForegroundColor Green
    } catch {
        Write-Host "Disk $Number Cleared Unsuccessfully" -ForegroundColor Red
    }

    Get-Disk -Number $Number | Format-Table -AutoSize

    pause

}
