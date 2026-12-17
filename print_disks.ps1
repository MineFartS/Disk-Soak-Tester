param(
    [int32] $Number = $null
)

$DiskTableFormat = @(
    "Number",
    "FriendlyName", 
    @{
        Label = "SerialNumber"
        Expression = { $_.SerialNumber.Trim() }
    },
    @{
        Label = "Total Size"
        Expression = { 
            if ($_.Size -ge 1TB) { "{0:N2} TB" -f ($_.Size / 1TB) } 
            else { "{0:N2} GB" -f ($_.Size / 1GB) } 
        }
    }
)

$disks = $null
if ($Number -eq $null) {
    $disks = Get-Disk `
        -Number $Number `
        -ErrorAction SilentlyContinue
} else {
    $disks = (Get-Disk | Where-Object Number -ne 0)
}
 

$disks | Format-Table $DiskTableFormat -AutoSize

