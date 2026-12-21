# SecureCloud – Zero-Trust Azure Infrastructure

A hands-on Azure cloud infrastructure and security portfolio project demonstrating secure network architecture, identity-based access control, managed identities, Azure Storage integration, Linux administration, and application-level role-based access control.

## Project Overview

SecureCloud demonstrates how to design, deploy, secure, and validate a cloud-hosted application using Microsoft Azure services and security principles.

The project focuses on:

- Identity-centric security using Microsoft Entra ID.
- Least-privilege access through application roles.
- Managed Identity for Azure service authentication.
- Network segmentation and traffic control.
- Azure Firewall and Load Balancer configuration.
- Linux-based application hosting.
- Infrastructure documentation and deployment validation.

**Project status:** Core implementation completed. Documentation and portfolio finalization in progress.

## Technology Stack

| Category | Technologies |
|---|---|
| Cloud platform | Microsoft Azure |
| Identity | Microsoft Entra ID |
| Compute | Azure Virtual Machines, Ubuntu Linux |
| Networking | Virtual Network, Subnets, NSG, UDR |
| Network security | Azure Firewall Basic |
| Load balancing | Azure Standard Internal Load Balancer |
| Storage | Azure Blob Storage |
| Identity integration | Managed Identity |
| Application | Python, Flask, Gunicorn |
| Web server | Nginx |
| Authentication | Microsoft Authentication Library (MSAL) |
| Security | RBAC, least privilege, network restrictions |
| Scripting | PowerShell, Bash |
| Infrastructure as Code | Azure Bicep (under development) |
| Version control | Git and GitHub |

## Architecture Overview

The project consists of two main implementation areas.

### 1. SecureCloud Application Environment

- Ubuntu Linux virtual machine.
- Python Flask application hosted using Gunicorn.
- Microsoft Entra ID authentication.
- Admin and Viewer application roles.
- Azure Blob Storage integration using Managed Identity.
- Secure application configuration and environment variables.
- External access through Tailscale Funnel.

### 2. Azure Network Security Lab

- Dedicated Azure Virtual Network.
- Separate firewall and backend subnets.
- Azure Firewall Basic.
- Internal Standard Load Balancer.
- Network Security Group rules.
- User-defined route directing backend default traffic through Azure Firewall.
- DNAT for controlled inbound HTTP access.

The network security lab was deployed and tested separately. Its temporary resources were removed after validation to minimize Azure costs.

## Security Implementation

### Microsoft Entra ID Authentication

Configured an application registration named `SC-WebApp-Identity`.

Implemented:

- Microsoft Entra ID sign-in.
- MSAL authentication flow.
- Redirect URI configuration.
- External guest-user access testing.
- Application role assignment.

### Application Role-Based Access Control

Implemented two application roles:

| Role | Permissions |
|---|---|
| SecureCloud.Admin | View files, download files, upload files, and access authorized diagnostics |
| SecureCloud.Viewer | View and download files |

Validation included:

- Admin access to authorized functions.
- Viewer access to permitted functions.
- Viewer upload restriction.
- Server-side authorization checks.
- HTTP 403 response for unauthorized operations.

### Managed Identity

Configured Azure Managed Identity for application-to-storage authentication.

The application accesses Azure Blob Storage without embedding storage account credentials in application code.

### Network Security

Implemented:

- Network segmentation.
- NSG inbound restrictions.
- Firewall DNAT.
- Source public IP restriction.
- Internal load balancing.
- Firewall-routed outbound traffic.

## Implementation Documentation

Detailed implementation documents are maintained in the `docs/` directory and project root.

| Document | Description |
|---|---|
| `docs/linux-vm-deployment.md` | Linux VM deployment |
| `docs/entra-app-registration.md` | Entra ID application registration |
| `docs/managed-identity.md` | Managed Identity configuration |
| `docs/phase-06-azure-firewall-load-balancer.md` | Firewall, Load Balancer and network routing |
| `phase-09-application-rbac.md` | Application-level RBAC implementation |

## Validation Evidence

The `reports/` directory contains sanitized CSV reports:

- `azure-resource-groups.csv`
- `azure-resource-inventory.csv`
- `azure-storage-inventory.csv`
- `azure-vm-status.csv`
- `deployment-validation.csv`

These reports provide supporting evidence of Azure resource organization, inventory, VM status, storage configuration, and deployment validation.

## Phase 6 – Network Validation Results

| Test | Result |
|---|---|
| Backend Nginx service | Successful |
| Internal Load Balancer inbound path | Validated through DNAT |
| Firewall DNAT | HTTP 200 OK |
| Approved Ubuntu repository HTTPS | HTTP 200 OK |
| Unapproved HTTPS destination | Inconclusive; diagnostic logs not configured |

### Architecture Limitations

- The load balancer test used one backend VM; high availability was not demonstrated.
- Inbound application testing used HTTP rather than HTTPS.
- Outbound deny behavior was not conclusively verified using firewall logs.
- Firewall diagnostic logging was skipped to minimize cost.
- DNAT source IP restriction requires updating when the client public IP changes.

## Repository Structure

```text
azure-securecloud-zero-trust/
│
├── docs/
│   ├── entra-app-registration.md
│   ├── linux-vm-deployment.md
│   ├── managed-identity.md
│   └── phase-06-azure-firewall-load-balancer.md
│
├── reports/
│   ├── azure-resource-groups.csv
│   ├── azure-resource-inventory.csv
│   ├── azure-storage-inventory.csv
│   ├── azure-vm-status.csv
│   └── deployment-validation.csv
│
├── bicep/
│   └── main.json
│
├── phase-09-application-rbac.md
└── README.md
```

## Learning Outcomes

This project demonstrates practical experience with:

- Azure infrastructure administration.
- Linux VM deployment and troubleshooting.
- Microsoft Entra ID authentication.
- Managed Identity and Azure Storage.
- Application-level RBAC.
- Azure networking and firewall configuration.
- Internal load balancing.
- PowerShell and Bash administration.
- Security validation and technical documentation.
- Git-based project management.

## Future Improvements

Potential enhancements include:

- Complete and validate reusable Bicep deployment templates.
- Integrate Azure Monitor and Log Analytics.
- Configure HTTPS with a trusted certificate.
- Expand the backend pool to demonstrate high availability.
- Add automated deployment and validation workflows.
- Implement additional security monitoring and alerting.

## Cost Management

Temporary network lab resources were deleted after Phase 6 testing to avoid ongoing firewall and VM charges.

The main application environment is managed separately. Resources should be started only when required for testing and demonstration.

## Disclaimer

This is a personal technical portfolio and learning project. Resource names, architecture, and implementation details are provided for educational and demonstration purposes.

---

**Project:** SecureCloud – Zero-Trust Azure Infrastructure  
**Repository:** [azure-securecloud-zero-trust](https://github.com/riyaz-ahmed-taj/azure-securecloud-zero-trust)