
$ErrorActionPreference = "Stop"

$SubscriptionId = "9418d09c-1472-4714-814c-7c237208d2f8"

Write-Host "SecureCloud Resource Group Report" -ForegroundColor Cyan

Set-AzContext -SubscriptionId $SubscriptionId -ErrorAction Stop | Out-Null

$Groups = Get-AzResourceGroup

$Report = $Groups | Select-Object `
    ResourceGroupName,
    Location,
    @{Name="Project";Expression={$_.Tags["Project"]}},
    @{Name="Environment";Expression={$_.Tags["Environment"]}},
    @{Name="Owner";Expression={$_.Tags["Owner"]}}

$ProjectRoot = Split-Path $PSScriptRoot -Parent
$ReportFolder = Join-Path $ProjectRoot "reports"

New-Item -ItemType Directory -Path $ReportFolder -Force | Out-Null

$ReportFile = Join-Path $ReportFolder "azure-resource-groups.csv"

$Report | Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

$Report | Format-Table -AutoSize

Write-Host "Resource group report saved to: $ReportFile" -ForegroundColor Green
