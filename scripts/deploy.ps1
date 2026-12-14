
param(
    [switch]$ConfirmDeployment
)

$ErrorActionPreference = "Stop"

$Location = "centralindia"
$TemplateFile = Join-Path $PSScriptRoot "..\bicep\main.bicep"

Write-Host "SecureCloud Bicep Deployment" -ForegroundColor Cyan

if (-not (Test-Path $TemplateFile)) {
    throw "Bicep template not found: $TemplateFile"
}

if (-not $ConfirmDeployment) {
    Write-Host "Running deployment preview only..." -ForegroundColor Yellow

    az deployment sub what-if `
        --location $Location `
        --template-file $TemplateFile

    if ($LASTEXITCODE -ne 0) {
        throw "Deployment preview failed."
    }

    Write-Host "Preview completed. No resources were deployed." -ForegroundColor Green
}
else {
    Write-Host "Deployment requested." -ForegroundColor Yellow

    az deployment sub create `
        --location $Location `
        --template-file $TemplateFile

    if ($LASTEXITCODE -ne 0) {
        throw "Deployment failed."
    }

    Write-Host "Deployment completed." -ForegroundColor Green
}
