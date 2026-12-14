
$ErrorActionPreference = "Stop"

$SubscriptionId = "9418d09c-1472-4714-814c-7c237208d2f8"

Write-Host "SecureCloud Deployment Validation" -ForegroundColor Cyan

Set-AzContext -SubscriptionId $SubscriptionId -ErrorAction Stop | Out-Null

$Checks = @()

# Check resource groups
$ExpectedGroups = @(
    "rg-securecloud-dev",
    "rg-securecloud-vm",
    "rg-securecloud-iac-lab"
)

foreach ($GroupName in $ExpectedGroups) {
    $Exists = $null -ne (Get-AzResourceGroup -Name $GroupName -ErrorAction SilentlyContinue)

    $Checks += [PSCustomObject]@{
        Component = "Resource Group"
        Name      = $GroupName
        Status    = if ($Exists) { "PASS" } else { "NOT FOUND" }
    }
}

# Check virtual machine
$VM = Get-AzVM -Name "vm-securecloud-linux01" -ResourceGroupName "rg-securecloud-vm" -ErrorAction SilentlyContinue

$Checks += [PSCustomObject]@{
    Component = "Virtual Machine"
    Name      = "vm-securecloud-linux01"
    Status    = if ($null -ne $VM) { "PASS" } else { "NOT FOUND" }
}

# Check storage account
$Storage = Get-AzStorageAccount -Name "scsecureclouddata01" -ResourceGroupName "rg-securecloud-dev" -ErrorAction SilentlyContinue

$Checks += [PSCustomObject]@{
    Component = "Storage Account"
    Name      = "scsecureclouddata01"
    Status    = if ($null -ne $Storage) { "PASS" } else { "NOT FOUND" }
}

$ProjectRoot = Split-Path $PSScriptRoot -Parent
$ReportFolder = Join-Path $ProjectRoot "reports"

New-Item -ItemType Directory -Path $ReportFolder -Force | Out-Null

$ReportFile = Join-Path $ReportFolder "deployment-validation.csv"

$Checks | Format-Table -AutoSize
$Checks | Export-Csv -Path $ReportFile -NoTypeInformation -Encoding UTF8

Write-Host "Validation report saved to: $ReportFile" -ForegroundColor Green
