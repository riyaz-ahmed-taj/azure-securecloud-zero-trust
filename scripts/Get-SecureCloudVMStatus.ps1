
$ErrorActionPreference = "Stop"

$SubscriptionId = "9418d09c-1472-4714-814c-7c237208d2f8"

Write-Host "SecureCloud VM Status Report" -ForegroundColor Cyan

Set-AzContext -SubscriptionId $SubscriptionId -ErrorAction Stop | Out-Null

$VMs = Get-AzVM -Status

$VMReport = foreach ($VM in $VMs) {

    $StatusDetails = Get-AzVM -ResourceGroupName $VM.ResourceGroupName `
                              -Name $VM.Name `
                              -Status

    $PowerState = ($StatusDetails.Statuses |
        Where-Object { $_.Code -like "PowerState/*" } |
        Select-Object -First 1).DisplayStatus

    [PSCustomObject]@{
        VMName        = $VM.Name
        ResourceGroup = $VM.ResourceGroupName
        Location      = $VM.Location
        VMSize        = $VM.HardwareProfile.VmSize
        PowerState    = $PowerState
    }
}

$ProjectRoot = Split-Path $PSScriptRoot -Parent
$ReportFolder = Join-Path $ProjectRoot "reports"

New-Item -ItemType Directory -Path $ReportFolder -Force | Out-Null

$ReportFile = Join-Path $ReportFolder "azure-vm-status.csv"

$VMReport |
    Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

$VMReport | Format-Table -AutoSize

Write-Host "VM report saved to: $ReportFile" -ForegroundColor Green
