# SecureCloud – Zero-Trust Azure Infrastructure

**A hands-on Microsoft Azure portfolio project demonstrating cloud infrastructure administration, identity security, networking, monitoring, governance, and Infrastructure as Code.**

---

## 1. Project Overview

SecureCloud is a practical Azure infrastructure project designed around Microsoft Zero Trust security principles.

The project demonstrates how to build and administer a cloud environment using Microsoft Azure services, secure application access, implement identity-based permissions, monitor infrastructure activities, and automate deployments.

It combines practical Azure implementation with PowerShell administration, Bicep templates, security controls, technical documentation, and troubleshooting.

**Primary objectives:**
- Build and manage Azure infrastructure.
- Implement identity and access management.
- Apply least-privilege access and Zero Trust principles.
- Secure application access to Azure Storage.
- Configure cloud monitoring and logging.
- Implement Azure governance and policy controls.
- Automate infrastructure deployment using Bicep.
- Document implementation procedures and troubleshooting.

## 2. Architecture Overview

The consolidated architecture illustrates the major services and security controls covered by this project.

> **Architecture diagram:** See the [SecureCloud Master Guide](docs/SECURECLOUD-ZERO-TRUST-MASTER-GUIDE.md) for the consolidated architecture and phase-wise architecture diagrams.

The architecture covers:

- Microsoft Entra ID for identity and authentication.
- Azure RBAC and application roles for authorization.
- Azure Virtual Network, subnets and Network Security Groups.
- Azure Linux Virtual Machine hosting the application.
- Azure Storage Blob with Managed Identity integration.
- Azure Key Vault for secret management.
- Azure Monitor and Log Analytics for monitoring.
- Azure Policy for governance.
- Bicep and PowerShell for infrastructure administration.

**Note:** This is a consolidated logical architecture of the project. It does not mean all components are currently deployed and running together.

## 3. Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | Microsoft Azure |
| Identity | Microsoft Entra ID |
| Compute | Azure Virtual Machines, Ubuntu Linux |
| Networking | VNet, Subnets, NSG, Load Balancer, Azure Firewall |
| Storage | Azure Storage, Blob Storage |
| Security | Azure RBAC, Managed Identity, Key Vault |
| Application | Python, Flask, Gunicorn |
| Monitoring | Azure Monitor, Log Analytics, KQL |
| Governance | Azure Policy, Activity Logs |
| Infrastructure as Code | Bicep |
| Administration | PowerShell, Azure PowerShell |
| Version Control | Git, GitHub |
| Secure Connectivity | Tailscale |

## 4. Project Implementation Phases

The original project consists of eight phases.

| Phase | Implementation Area | Status |
|---|---|---|
| 01 | Azure Foundation and Governance | Implemented; additional controls documented |
| 02 | Microsoft Entra ID and Identity Management | Completed |
| 03 | Azure Linux VM and Networking | Completed |
| 04 | Azure Storage and Managed Identity | Completed |
| 05 | Web Application Development and Deployment | Completed |
| 06 | Azure Load Balancer and Firewall Architecture | Tested; lab resources deleted |
| 07 | Windows 11 Azure Administration | Read-only exercises completed |
| 08 | Bicep, PowerShell, GitHub and Documentation | Completed |

### Additional Security Enhancements

The following enhancements extend the original eight-phase roadmap:

**Application-Level RBAC**
- Microsoft Entra ID application registration.
- SecureCloud.Admin and SecureCloud.Viewer application roles.
- Role-based application authorization.
- External guest user access testing.
- Upload permissions restricted to administrators.

**Azure Key Vault**
- Azure Key Vault deployment.
- Azure RBAC permission model.
- Secret creation and management.
- Diagnostic settings and Log Analytics integration.
- Audit event investigation using KQL.

Refer to the individual technical guides for implementation details.

## 5. Repository Structure

The repository is organized into dedicated folders for infrastructure, automation, application development, documentation, and project evidence.

| Folder / File | Purpose |
|---|---|
| `application/` | Application source code and related files |
| `architecture/` | Architecture diagrams and design references |
| `infrastructure/` | Infrastructure deployment organization, including Azure CLI, PowerShell and Bicep folders |
| `bicep/` | Bicep templates and generated ARM JSON |
| `scripts/` | PowerShell automation and administration scripts |
| `docs/` | Detailed project documentation and configuration guides |
| `documentation/` | Supporting project documentation, where applicable |
| `cost-management/` | Cost-management references and documentation |
| `security/` | Security-related project materials |
| `reports/` | Azure inventory and validation reports |
| `screenshots/` | Implementation evidence and screenshots |
| `README.md` | Project overview and navigation |
| `.gitkeep` | Placeholder files used to preserve empty folders in Git |

*Folder contents may evolve as the project is expanded. Refer to the repository for the current file structure.*

## 6. Security and Zero Trust Principles

The project demonstrates the following security practices:

- **Verify explicitly:** Use Microsoft Entra ID for identity authentication.
- **Least privilege:** Assign only the permissions required for a task.
- **Identity-based access:** Use Managed Identity for application access to Azure Storage.
- **Application authorization:** Enforce Admin and Viewer roles.
- **Data protection:** Use Azure Storage access controls and Key Vault for secret management.
- **Network security:** Organize workloads into subnets and apply NSG controls.
- **Governance:** Enforce required resource tagging through Azure Policy.
- **Monitoring:** Collect Azure activity and diagnostic logs in Log Analytics.

## 7. Monitoring and Governance

The project includes practical monitoring and governance exercises using:

- Azure Monitor and Log Analytics workspace.
- Subscription Activity Log diagnostic settings.
- Storage diagnostic settings.
- Key Vault diagnostic settings.
- Kusto Query Language (KQL) saved queries.
- Azure Policy assignments.
- Failed administrative operation alert.
- Azure resource inventory and validation reports.

Some notification and cost-governance configurations are documented as future operational steps rather than enabled services.

## 8. Infrastructure as Code and Automation

Bicep templates were used to deploy Azure infrastructure.

**Key implementation areas:**
- Resource group deployment.
- Virtual Network creation.
- Subnet configuration.
- Network Security Group deployment.
- Subnet and NSG association.
- Deployment validation using Azure tools.

PowerShell was used for Azure authentication, subscription context selection, resource inventory, and read-only infrastructure administration.

Explore the [`bicep/`](bicep/) and [`scripts/`](scripts/) directories for the available implementation files.

## 9. Documentation and Troubleshooting

The complete technical reference is available here:

**[Open the SecureCloud Zero-Trust Master Guide](docs/SECURECLOUD-ZERO-TRUST-MASTER-GUIDE.md)**

It includes:
- Consolidated project architecture.
- Phase-wise architecture diagrams.
- Component descriptions and responsibilities.
- Step-by-step configuration procedures.
- Security implementation details.
- Troubleshooting records from practical exercises.
- Validation procedures.
- Implementation status and improvement recommendations.

Additional technical documents are available in the [`docs/`](docs/) directory.

## 10. Implementation Status and Cost Awareness

The project was implemented with an emphasis on practical learning and cost control.

- Some temporary lab resources were deleted after successful testing.
- The Phase 6 Firewall and Load Balancer lab was tested and its resource group subsequently deleted.
- The primary Linux VM was deallocated to reduce compute costs.
- Some advanced governance and notification configurations remain documented rather than enabled.
- The consolidated architecture represents the overall project design, not a claim that all resources are continuously running.

Refer to the master guide for detailed implementation status and deferred activities.

## 11. Skills Demonstrated

- Azure Infrastructure Administration
- Microsoft Entra ID and Identity Management
- Windows and Linux Administration
- Azure Networking and Security
- Azure Storage and Managed Identity
- Application-Level Role-Based Access Control
- Azure Key Vault and Secret Management
- Azure Monitor and Log Analytics
- KQL and Troubleshooting
- Azure Policy and Governance
- PowerShell Administration
- Bicep Infrastructure as Code
- Git and GitHub Documentation

## 12. Project Author

**Riyaz Taj**

Azure Infrastructure | Windows Administration | Cloud Security | Infrastructure Automation

GitHub: [riyaz-ahmed-taj](https://github.com/riyaz-ahmed-taj)

---

**Project:** SecureCloud – Zero-Trust Azure Infrastructure

**Platform:** Microsoft Azure

**Purpose:** Practical cloud infrastructure, security, administration and automation portfolio.

