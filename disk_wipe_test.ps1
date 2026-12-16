param(
    [int32] $Slot,
    [String] $Letter
)

$PSDefaultParameterValues['*:ErrorAction'] = 'Stop'

$Host.UI.RawUI.WindowTitle = "Slot $Slot"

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

function Write-SuccessMsg([bool]$Success) {
    $msg = "Disk $Number in Slot $Slot Cleared"
    if ($Success) {
        Write-Host $msg + " Successfully" -ForegroundColor Green
    } else {
        Write-Host $msg + " Unsuccessfully" -ForegroundColor Red
    }
}

while ($true) {

    Clear-Host

    pnputil.exe /scan-devices

    Get-Disk | Where-Object Number -ne 0 | Format-Table $DiskTableFormat -AutoSize

    $Number = Read-Host "Number"

    if ($Number -eq "") {
        continue
    }
    
    Clear-Host

    
    try {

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
        
        & "$PSScriptRoot\stressdisk.exe" run "$Letter`:"

        Write-SuccessMsg $true

    } catch {
        Write-Host $_.Exception.Message -ForegroundColor Yellow
        Write-SuccessMsg $false
    }

    Get-Disk -Number $Number -ErrorAction SilentlyContinue | Format-Table $DiskTableFormat -AutoSize

    pause

}
