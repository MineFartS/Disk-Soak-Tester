param(
    [int32] $Slot
)


$PSDefaultParameterValues['*:ErrorAction'] = 'Stop'

$Host.UI.RawUI.WindowTitle = "Slot $Slot"

function Clear-Disk2($Number) {
    Clear-Disk `
        -Number $Number `
        -RemoveData `
        -RemoveOEM `
        -Confirm:$false `
        -Verbose
}

$DiskTableFormat = @(
    "Number",
    "FriendlyName", 
    @{
        Label = "Total Size"
        Expression = { 
            if ($_.Size -ge 1TB) { "{0:N2} TB" -f ($_.Size / 1TB) } 
            else { "{0:N2} GB" -f ($_.Size / 1GB) } 
        }
    }
)

while ($true) {

    Clear-Host

    pnputil.exe /scan-devices

    Get-Disk | Where-Object Number -ne 0 | Format-Table $DiskTableFormat -AutoSize

    $Number = Read-Host "Number"

    if ($Number -eq "") {
        continue
    }
    
    Clear-Host

    $msg = "Disk $Number in Slot $Slot Cleared"
    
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

        Write-Host $msg + " Successfully" -ForegroundColor Green

    } catch {
        Write-Host $_.Exception.Message -ForegroundColor Yellow
        Write-Host $msg + " Unsuccessfully" -ForegroundColor Red
    }

    Get-Disk -Number $Number -ErrorAction SilentlyContinue | Format-Table $DiskTableFormat -AutoSize

    pause

}
