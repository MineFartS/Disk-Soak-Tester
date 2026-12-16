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
        
        $var = New-Variable `
            -Name ([guid]::NewGuid().ToString("N")) `
            -Value $null `
            -PassThru

        & "$PSScriptRoot\stressdisk.exe" `
            '-statsfile' "$env:TEMP\$($var.Name).json" `
            'run' "$Letter`:" `
            *>&1 | Tee-Object -Variable $var.Name
        
        $outp = (Get-Variable $var.Name).Value

        Write-SuccessMsg ($outp -notcontains "A device which does not exist was specified")

    } catch {
        Write-Host $_.Exception.Message -ForegroundColor Yellow
        Write-SuccessMsg $false
    }

    Get-Disk -Number $Number -ErrorAction SilentlyContinue | Format-Table $DiskTableFormat -AutoSize

    pause

}
