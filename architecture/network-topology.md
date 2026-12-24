# Azure SecureCloud - network-topology
# SecureCloud – Network Topology

## 1. Purpose

This document describes the network architecture implemented and tested during the SecureCloud Azure project.

It covers Virtual Networks, subnet segmentation, Network Security Groups, Linux VM connectivity, and the separate Azure Firewall and Load Balancer lab.

## 2. Main Application Network

The primary application environment uses an Azure Virtual Network to provide private network connectivity to the Linux application VM.

### Network Architecture Diagram

```mermaid
flowchart TB
    INTERNET["External User / Internet"]
    TAILSCALE["Tailscale Secure Connectivity"]
    
    subgraph AZURE["Microsoft Azure"]
        subgraph VNET["Application Virtual Network"]
            NSG["Network Security Group"]
            SUBNET["Application Subnet"]
            VM["Ubuntu Linux VM<br/>vm-securecloud-linux01"]
            APP["Flask Application<br/>127.0.0.1:5000"]
        end
        STORAGE["Azure Storage Account<br/>Blob Container"]
    end

    INTERNET --> TAILSCALE
    TAILSCALE --> VM
    NSG --> SUBNET
    SUBNET --> VM
    VM --> APP
    APP --> STORAGE
```

### Main Network Details

| Component | Configuration |
|---|---|
| Virtual Network | `vm-securecloud-linux01-vnet` |
| VM | `vm-securecloud-linux01` |
| Operating System | Ubuntu 22.04.5 |
| VM Size | Standard_B2ats_v2 |
| Private IP | 10.1.1.4 |
| Tailscale IP | 100.96.151.90 |
| Public IP | Not assigned |
| Application Port | TCP 5000, localhost binding |
| Application Access | Tailscale Funnel HTTPS endpoint |

*The application service listens on localhost. Tailscale Funnel provides the external HTTPS access path.*

## 3. Network Segmentation – Bicep Environment

A separate network environment was deployed using Bicep.

### Bicep Network Diagram

```mermaid
flowchart TB
    subgraph RG["Resource Group: rg-securecloud-iac-lab"]
        VNET["vnet-securecloud-iac<br/>10.30.0.0/16"]

        subgraph SUBNETS["Virtual Network Subnets"]
            APP["snet-app<br/>10.30.1.0/24"]
            MGMT["snet-management<br/>10.30.2.0/24"]
            PE["snet-private-endpoints<br/>10.30.3.0/24"]
        end

        NSG["nsg-securecloud-app"]
    end

    VNET --> APP
    VNET --> MGMT
    VNET --> PE
    NSG --> APP
```

### Bicep Network Addressing

| Network Component | Address Range | Purpose |
|---|---|---|
| VNet | 10.30.0.0/16 | Overall network address space |
| Application subnet | 10.30.1.0/24 | Application workloads |
| Management subnet | 10.30.2.0/24 | Management network allocation |
| Private Endpoint subnet | 10.30.3.0/24 | Private endpoint network allocation |
| Application NSG | `nsg-securecloud-app` | Network traffic filtering |

The application subnet is associated with the application NSG.

**Important:** The subnet names represent the intended network segmentation. They do not imply that application VMs, management systems or private endpoints were deployed in every subnet.

## 4. Azure Firewall and Load Balancer Lab

A separate networking lab was performed to understand Azure Firewall architecture and Load Balancer traffic distribution.

### Lab Network Diagram

```mermaid
flowchart TB
    CLIENT["Client / Internet"]
    LB["Azure Load Balancer"]
    FW["Azure Firewall"]

    subgraph VNET["vnet-securecloud-network-lab"]
        FWS["AzureFirewallSubnet<br/>10.20.0.0/26"]
        FWMS["AzureFirewallManagementSubnet<br/>10.20.0.64/26"]
        BACKEND["snet-backend<br/>10.20.1.0/24"]
        VM1["Backend VM"]
        VM2["Backend VM"]
    end

    CLIENT --> LB
    LB --> VM1
    LB --> VM2
    FW --> FWS
    FW --> FWMS
    FWS --> BACKEND
    BACKEND --> VM1
    BACKEND --> VM2
```

*This is a conceptual lab architecture. It illustrates the intended components and traffic flow, not a claim that every path shown was deployed or validated.*

### Lab Network Addressing

| Component | Address Range |
|---|---|
| Virtual Network | 10.20.0.0/16 |
| AzureFirewallSubnet | 10.20.0.0/26 |
| AzureFirewallManagementSubnet | 10.20.0.64/26 |
| Backend subnet | 10.20.1.0/24 |

The lab resource group was `rg-securecloud-network-lab`.

**Implementation status:** The network lab was tested and its resources were subsequently deleted to avoid unnecessary Azure charges.

## 5. Network Security Groups

Network Security Groups provide network traffic filtering through inbound and outbound security rules.

The project included:

- NSG deployment and configuration.
- Default NSG rule review.
- Application subnet NSG association through Bicep.
- Documentation of additional NSG security auditing.

The Bicep-created application NSG retained its default rules; custom security rules were not added.

## 6. Application Connectivity

The SecureCloud application uses the following connectivity model:

1. Users access the application through its HTTPS endpoint.
2. Tailscale provides secure connectivity to the Linux VM.
3. The Flask application runs through Gunicorn.
4. Gunicorn listens on `127.0.0.1:5000`.
5. The application uses Managed Identity to access Azure Blob Storage.

The VM has no directly assigned public IP address.

## 7. Network Configuration and Deployment

The project used Azure Portal and Azure PowerShell for infrastructure administration, with Bicep for repeatable network deployment.

Key deployment activities:

1. Create a resource group.
2. Create a Virtual Network.
3. Define subnet address ranges.
4. Create Network Security Groups.
5. Associate the application NSG with its subnet.
6. Validate the deployed network resources.
7. Review connectivity and security settings.

Refer to the Bicep templates in the [`../bicep/`](../bicep/) directory.

## 8. Troubleshooting Reference

| Issue | Cause / Resolution |
|---|---|
| `New-AzVirtualNetwork` not recognized | Install/import the required Az.Network module and verify the cmdlet is available. |
| Az.Network module installation warning | Az.Accounts was already loaded; use the installed module after confirming its availability. |
| `Get-AzVMSize -Location` parameter error | The available Az.Compute command syntax differed; Azure CLI `az vm list-sizes` was used instead. |
| Application connection failure | Check service status, localhost binding, Tailscale connectivity and Funnel configuration. |
| Resource deployment blocked by Azure Policy | Include the required `Project=SecureCloud` tag. |

## 9. Related Documents

- [Architecture Overview](architecture-overview.md)
- [Security Design](security-design.md)
- [SecureCloud Master Guide](../docs/SECURECLOUD-ZERO-TRUST-MASTER-GUIDE.md)

---

*SecureCloud – Zero-Trust Azure Infrastructure Portfolio Project*
