# Phase 7 - Windows 11 Azure Administration

## 1. Objective
Configure and use Windows 11 as an Azure administration workstation using Azure CLI and Azure PowerShell.

## 2. Environment

| Component | Configuration |
|---|---|
| Operating System | Windows 11 |
| PowerShell | Windows PowerShell 5.1 |
| Azure Account | Microsoft Entra ID account |
| Subscription | Azure Projects |
| Tenant | Default Directory |
| Cloud Environment | AzureCloud |

## 3. Azure PowerShell Modules

Verified the following installed modules:

| Module | Version |
|---|---|
| Az.Accounts | 5.5.5 |
| Az.Compute | 11.12.0 |
| Az.Network | 8.6.0 |
| Az.Resources | 10.2.3 |
| Az.Storage | 9.8.0 |

The individual modules were imported and used successfully.

## 4. Azure Authentication

Connected to Azure using:

```powershell
Connect-AzAccount
```

Selected the project subscription:

```powershell
Set-AzContext -Subscription "Azure Projects"
```

Verified the active Azure context:

```powershell
Get-AzContext
```

Authentication and subscription context were successful.

## 5. Azure Administration Exercises

### Resource Group inventory

```powershell
Get-AzResourceGroup | Format-Table ResourceGroupName, Location, ProvisioningState
```

### Azure resource inventory

```powershell
Get-AzResource | Format-Table Name, ResourceType, ResourceGroupName, Location
```

### Virtual Machine status

```powershell
Get-AzVM -ResourceGroupName "rg-securecloud-vm" -Name "vm-securecloud-linux01" -Status
```

### Storage Account inventory

```powershell
Get-AzStorageAccount -ResourceGroupName "rg-securecloud-dev" |
Format-Table StorageAccountName, Location, Kind, Sku
```

### Virtual Network inventory

```powershell
Get-AzVirtualNetwork |
Format-Table Name, ResourceGroupName, Location, AddressSpace
```

### Network Security Group inventory

```powershell
Get-AzNetworkSecurityGroup |
Format-Table Name, ResourceGroupName, Location
```

## 6. Skills Demonstrated

- Windows PowerShell administration.
- Azure PowerShell module management.
- Azure authentication and subscription context.
- Resource Group administration and inventory.
- Azure resource discovery.
- Virtual Machine status monitoring.
- Storage Account administration.
- Virtual Network and NSG inventory.

## 7. Deferred Enhancements

The following practical exercises were not implemented in this phase:

- Creating and modifying Azure resources through PowerShell.
- Updating resource tags.
- Starting and stopping Azure Virtual Machines through PowerShell.
- Advanced scripting and automation.

These remain potential future enhancements.

## 8. Outcome

Successfully configured Windows PowerShell 5.1 for Azure administration, authenticated to the Azure Projects subscription, verified the active context, and performed practical read-only administration exercises across Azure resources.

This phase establishes a Windows-based Azure administration workstation for the SecureCloud portfolio project.