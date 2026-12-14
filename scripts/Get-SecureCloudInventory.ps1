
$ErrorActionPreference = "Stop"

$SubscriptionId = "9418d09c-1472-4714-814c-7c237208d2f8"

Write-Host "SecureCloud Azure Resource Inventory" -ForegroundColor Cyan

# Set the Azure subscription context
Set-AzContext -SubscriptionId $SubscriptionId -ErrorAction Stop | Out-Null

# Retrieve Azure resources
$Resources = Get-AzResource -DefaultProfile (Get-AzContext)

# Prepare report folder
$ProjectRoot = Split-Path $PSScriptRoot -Parent
$ReportFolder = Join-Path $ProjectRoot "reports"

New-Item -ItemType Directory -Path $ReportFolder -Force | Out-Null

# Export inventory to CSV
$ReportFile = Join-Path $ReportFolder "azure-resource-inventory.csv"

$Resources |
    Select-Object Name, ResourceType, ResourceGroupName, Location, ResourceId |
    Sort-Object ResourceGroupName, Name |
    Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

Write-Host "Inventory completed successfully." -ForegroundColor Green
Write-Host "Resources collected: $($Resources.Count)"
Write-Host "Report saved to: $ReportFile"
