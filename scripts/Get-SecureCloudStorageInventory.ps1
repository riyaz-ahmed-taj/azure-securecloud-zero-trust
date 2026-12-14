
$ErrorActionPreference = "Stop"

$SubscriptionId = "9418d09c-1472-4714-814c-7c237208d2f8"

Write-Host "SecureCloud Storage Inventory" -ForegroundColor Cyan

Set-AzContext -SubscriptionId $SubscriptionId -ErrorAction Stop | Out-Null

$StorageAccounts = Get-AzStorageAccount

$Report = $StorageAccounts | Select-Object `
    StorageAccountName,
    ResourceGroupName,
    Location,
    StorageAccountKind,
    SkuName,
    EnableHttpsTrafficOnly,
    MinimumTlsVersion

$ProjectRoot = Split-Path $PSScriptRoot -Parent
$ReportFolder = Join-Path $ProjectRoot "reports"

New-Item -ItemType Directory -Path $ReportFolder -Force | Out-Null

$ReportFile = Join-Path $ReportFolder "azure-storage-inventory.csv"

$Report | Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

$Report | Format-Table -AutoSize

Write-Host "Storage inventory saved to: $ReportFile" -ForegroundColor Green
