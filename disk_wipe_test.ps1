
$PSDefaultParameterValues['*:ErrorAction'] = 'Stop'

function Clear-Disk2($Number) {
    Clear-Disk `
        -Number $Number `
        -RemoveData `
        -RemoveOEM `
        -Confirm:$false `
        -Verbose
}

function Format-DiskTable([Parameter(ValueFromPipeline)] $table) {
    $table `
    | Select-Object Number, FriendlyName, @{
        Name = 'Total Size'
        Expression = { 
            if ($_.Size -ge 1TB) { "{0:N2} TB" -f ($_.Size / 1TB) } 
            else { "{0:N2} GB" -f ($_.Size / 1GB) } 
        }
    } `
    | Format-Table -AutoSize
}

while ($true) {

    Clear-Host

    Get-Disk | Where-Object Number -ne 0 | Format-DiskTable

    $Number = Read-Host "Number"

    if ($Number -eq "") {
        continue
    }
    
    Clear-Host
    
    try {

        $Disk = Get-Disk -Number $Number

        if ($Disk.PartitionStyle -ne 'RAW') {
            Clear-Disk2 -Number $Number
        }

        Initialize-Disk `
            -Number $Number `
            -PartitionStyle GPT `
            -Verbose
         
        $part = New-Partition `
            -DiskNumber $Number `
            -UseMaximumSize `
            -Verbose
        
        $part | Format-Volume `
            -FileSystem NTFS `
            -Full `
            -Verbose `
            -Confirm:$false
        
        Clear-Disk2 -Number $Number

        Write-Host "Disk $Number Cleared Successfully" -ForegroundColor Green

    } catch {
        Write-Host $_.Exception.Message -ForegroundColor Yellow
        Write-Host "Disk $Number Cleared Unsuccessfully" -ForegroundColor Red
    }

    Get-Disk -Number $Number -ErrorAction SilentlyContinue | Format-DiskTable

    pause

}
