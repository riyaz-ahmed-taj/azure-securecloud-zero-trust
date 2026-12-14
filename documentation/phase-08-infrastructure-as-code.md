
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

## PowerShell Automation

The following automation scripts were created and tested:

1. Get-SecureCloudInventory.ps1
   - Collects Azure resource inventory.
   - Exports resource details to CSV.

2. Get-SecureCloudVMStatus.ps1
   - Retrieves Azure VM configuration.
   - Reports VM power state.
   - Successfully reported vm-securecloud-linux01 as running.

3. Get-SecureCloudResourceGroups.ps1
   - Collects resource group names, regions and tags.

4. Get-SecureCloudStorageInventory.ps1
   - Collects Azure Storage Account configuration.
   - Exports storage inventory to CSV.

5. Test-SecureCloudDeployment.ps1
   - Validates the existence of expected resource groups, VM and Storage Account.

6. deploy.ps1
   - Performs Bicep What-If preview.
   - Supports controlled deployment.

## Generated Reports

Reports are saved locally in the reports directory:

- azure-resource-inventory.csv
- azure-vm-status.csv
- azure-resource-groups.csv
- azure-storage-inventory.csv
- deployment-validation.csv

## Testing Outcome

- Azure resource inventory: Executed.
- VM status report: Executed; VM running.
- Resource group inventory: Executed.
- Storage inventory: Executed.
- Deployment validation: Executed.
- Bicep deployment: Successful.
