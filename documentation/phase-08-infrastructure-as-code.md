
# Phase 8 – Infrastructure as Code and Automation

## Objective
Use Azure Bicep and PowerShell to automate Azure resource deployment and administration.

## Tools
- Azure CLI
- Azure Bicep
- Azure PowerShell
- Visual Studio Code
- GitHub

## Bicep Implementation
Created a subscription-scope Bicep template to deploy an Azure Resource Group.

Resource Group: rg-securecloud-iac-lab
Location: Central India

Tags:
- Project: SecureCloud
- Environment: Development
- Owner: Portfolio
- ManagedBy: Bicep

## Deployment Automation
Created scripts/deploy.ps1 to:
- Validate the Bicep template path.
- Run an Azure What-If deployment preview.
- Deploy the template when explicitly requested.

## Deployment Results
- Bicep compilation: Successful
- What-If preview: Successful
- Resource Group deployment: Successful
- Existing SecureCloud resources: Not modified

## Outcome
Successfully demonstrated subscription-scope Azure Bicep deployment and PowerShell automation.
