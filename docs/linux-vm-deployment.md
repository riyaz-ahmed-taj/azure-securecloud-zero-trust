
# Linux Virtual Machine Deployment

## 1. Project Overview

Deployed an Ubuntu Linux Virtual Machine in Microsoft Azure as part of the SecureCloud Zero-Trust Infrastructure project.

## 2. VM Configuration

| Setting | Configuration |
|---|---|
| Subscription | Azure Projects |
| Resource Group | rg-securecloud-vm |
| VM Name | vm-securecloud-linux01 |
| Region | Central India |
| Operating System | Ubuntu Server 22.04 LTS |
| VM Size | Standard B2ats_v2 |
| Authentication | SSH Public Key |
| Administrator | azureuser |
| Public IP | None |
| Public Inbound Ports | None |

## 3. Network Configuration

| Component | Name |
|---|---|
| Virtual Network | vm-securecloud-linux01-vnet |
| Subnet | default |
| Network Security Group | vm-securecloud-linux01-nsg |
| Custom Inbound Rules | None |
| Public IP | Not configured |

## 4. Security Implementation

- SSH public key authentication selected.
- No public IP assigned to the VM.
- No public inbound ports enabled during deployment.
- Default NSG security rules retained.
- Private key stored securely outside the GitHub repository.

## 5. Architecture Notes

Azure automatically created a separate Virtual Network for this VM.

The VM is currently isolated from the original project VNet:

vnet-securecloud-dev

Future implementation activities:

- Review and configure secure administrative access.
- Evaluate VNet peering between the two networks.
- Integrate the VM with the existing management subnet architecture.
- Configure managed identity.
- Implement Linux monitoring and security controls.

## 6. Deployment Status

Deployment completed successfully.

Further networking, access-control, and security hardening activities are planned.
