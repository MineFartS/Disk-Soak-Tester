
while ($true) {

    Clear-Host

    Get-Disk | Where-Object Number -ne 0 | Format-Table -AutoSize

    $Number = Read-Host "Number"
    
    Clear-Host
    
    try {

        $Disk = Get-Disk -Number $Number -ErrorAction Stop

        if ($Disk.PartitionStyle -eq 'RAW') {
            Initialize-Disk `
                -Number $Number `
                -PartitionStyle GPT `
                -ErrorAction Stop 
        }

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
        Write-Host $_.Exception.Message -ForegroundColor Yellow
    }

    Get-Disk -Number $Number | Format-Table -AutoSize

    pause

}
