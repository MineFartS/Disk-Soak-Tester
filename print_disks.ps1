param(
    [nullable[int]] $Number = $null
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

$disks = Get-Disk
if ($Number -eq $null) {
    $disks = $disks | Where-Object Number -ne 0
} else {
    $disks = $disks | Where-Object Number -eq $Number
}
 

$disks | Format-Table $DiskTableFormat -AutoSize

