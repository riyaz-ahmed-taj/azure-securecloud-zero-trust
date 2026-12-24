# Azure SecureCloud - Architecture Overview
# SecureCloud – Architecture Overview

## 1. Purpose

This document describes the consolidated logical architecture of the SecureCloud Zero-Trust Azure Infrastructure project.

The architecture brings together the Azure infrastructure, identity, application, networking, storage, security, monitoring, governance and automation components implemented across the project.

**Important:** This is a consolidated logical architecture. Some components were deployed in separate labs, and temporary lab resources were deleted after testing.

## 2. Consolidated Architecture Diagram

```mermaid
flowchart TB
    USER["Administrator / End User"]

    subgraph IDENTITY["Identity and Access Management"]
        ENTRA["Microsoft Entra ID"]
        APPROLE["Application Roles<br/>Admin / Viewer"]
        RBAC["Azure RBAC"]
        MI["System Assigned<br/>Managed Identity"]
    end

    subgraph NETWORK["Azure Network Infrastructure"]
        VNET["Azure Virtual Network"]
        SUBNET["Application / Management / Private Endpoint Subnets"]
        NSG["Network Security Groups"]
        LB["Azure Load Balancer<br/>(Phase 6 Lab)"]
        FW["Azure Firewall<br/>(Phase 6 Lab)"]
    end

    subgraph COMPUTE["Application and Compute"]
        VM["Ubuntu Linux VM"]
        FLASK["Python Flask Application"]
        GUNICORN["Gunicorn Service"]
    end

    subgraph DATA["Data and Secrets"]
        STORAGE["Azure Storage Account"]
        BLOB["Blob Container"]
        KV["Azure Key Vault"]
    end

    subgraph MONITORING["Monitoring and Governance"]
        MON["Azure Monitor"]
        LAW["Log Analytics Workspace"]
        KQL["KQL Queries and Audit Investigation"]
        POLICY["Azure Policy"]
        ACTIVITY["Azure Activity Logs"]
    end

    subgraph AUTOMATION["Administration and Automation"]
        PS["PowerShell / Azure CLI"]
        BICEP["Bicep Templates"]
        GITHUB["GitHub Repository"]
    end

    USER --> ENTRA
    ENTRA --> APPROLE
    ENTRA --> RBAC
    APPROLE --> FLASK
    RBAC --> MI

    VNET --> SUBNET
    SUBNET --> NSG
    SUBNET --> VM
    LB -. "Lab traffic distribution" .-> VM
    FW -. "Lab network control" .-> VNET

    VM --> GUNICORN
    GUNICORN --> FLASK
    FLASK --> MI
    MI --> STORAGE
    STORAGE --> BLOB
    FLASK -. "Secret management" .-> KV

    VM --> MON
    STORAGE --> MON
    KV --> MON
    MON --> LAW
    LAW --> KQL
    ACTIVITY --> LAW
    POLICY --> VNET

    PS --> GITHUB
    BICEP --> VNET
    BICEP --> GITHUB
    PS --> GITHUB
```

## 3. Architecture Components

| Component | Responsibility |
|---|---|
| Microsoft Entra ID | Identity authentication |
| Application Roles | Admin and Viewer application authorization |
| Azure RBAC | Azure resource permissions |
| Managed Identity | Passwordless application access to Azure resources |
| Virtual Network | Network isolation and connectivity |
| Subnets | Network segmentation |
| Network Security Groups | Network traffic filtering |
| Linux VM | Application hosting environment |
| Flask | Application logic and web interface |
| Gunicorn | Python application server |
| Azure Storage | Application file storage |
| Azure Key Vault | Secret management |
| Azure Monitor | Monitoring and diagnostic collection |
| Log Analytics | Centralized log analysis |
| KQL | Log investigation and reporting |
| Azure Policy | Resource governance |
| PowerShell / Azure CLI | Infrastructure administration |
| Bicep | Infrastructure as Code |
| GitHub | Version control and project documentation |

## 4. Main Application Access Flow

1. A user accesses the SecureCloud application.
2. Microsoft Entra ID authenticates the user.
3. The application receives the authenticated identity and role information.
4. The application checks the user's assigned application role.
5. Administrators can view, download and upload files.
6. Viewers can view and download files but cannot upload.
7. The application uses its Managed Identity to access Azure Blob Storage.
8. Azure RBAC determines whether the Managed Identity has permission to perform the requested storage operation.

## 5. Monitoring and Governance Flow

1. Azure resources generate activity and diagnostic events.
2. Diagnostic settings route supported logs to Log Analytics.
3. KQL queries are used to investigate events.
4. Azure Policy evaluates applicable resource configurations.
5. Administrative failures can be identified through Activity Log monitoring and alert rules.

## 6. Deployment and Administration

PowerShell, Azure CLI and Bicep support infrastructure administration and deployment.

GitHub maintains the source code, infrastructure templates, technical documentation, reports and implementation evidence.

## 7. Related Architecture Documents

- [Network Topology](network-topology.md)
- [Security Design](security-design.md)
- [Complete Project Master Guide](../docs/SECURECLOUD-ZERO-TRUST-MASTER-GUIDE.md)

---

*SecureCloud – Zero-Trust Azure Infrastructure Portfolio Project*
