# Azure SecureCloud – Zero-Trust Infrastructure
## Master Architecture, Implementation, Configuration and Troubleshooting Guide

**Project:** Azure SecureCloud – Zero-Trust Cloud Infrastructure  
**Repository:** `riyaz-ahmed-taj/azure-securecloud-zero-trust`  
**Deployment region:** Central India (`centralindia`)  
**Cloud platform:** Microsoft Azure  
**Infrastructure as Code:** Bicep  
**Administration:** Azure Portal, PowerShell, Linux  
**Project scope:** Original Phases 1–8 plus two security enhancements  
**Document type:** Master Technical Reference  
**Version:** 1.0  
**Status:** Portfolio implementation completed with documented deferred activities

---

# 1. Executive Summary

Azure SecureCloud is a practical cloud infrastructure portfolio project designed to demonstrate the implementation and administration of a secure Azure environment using Microsoft Azure services.

The project demonstrates how to establish a cloud foundation, implement identity and access controls, deploy Linux infrastructure, configure secure storage, deploy a web application, implement network security architecture, perform Windows-based Azure administration, and automate infrastructure using Bicep and PowerShell.

Two additional security enhancements extend the original implementation:

- Application-level Role-Based Access Control (RBAC) using Microsoft Entra ID.
- Azure Key Vault for centralized secret management and auditing.

The project also incorporates Azure Policy, Log Analytics, diagnostic settings, Activity Log alerts, and KQL queries to demonstrate governance, monitoring and operational visibility.

## 1.1 Project objectives

- Build a practical Azure infrastructure environment.
- Implement identity-based access and least privilege.
- Secure application and storage access.
- Demonstrate network segmentation and traffic control.
- Implement centralized monitoring and logging.
- Use Infrastructure as Code for repeatable deployments.
- Document troubleshooting and operational procedures.
- Produce a demonstrable cloud infrastructure portfolio.

## 1.2 Technology stack

| Category | Technologies |
|---|---|
| Cloud | Microsoft Azure |
| Identity | Microsoft Entra ID |
| Compute | Azure Linux VM, Ubuntu 22.04 |
| Networking | VNet, Subnets, NSG, Load Balancer, Azure Firewall |
| Storage | Azure Blob Storage |
| Application | Python, Flask, Gunicorn |
| Identity integration | Managed Identity, App Registration, Application Roles |
| Security | RBAC, Azure Policy, Key Vault |
| Monitoring | Log Analytics, Azure Monitor, KQL |
| Automation | PowerShell, Bicep |
| Source control | Git, GitHub |
| Remote access | Tailscale |

---

# 2. Overall Zero-Trust Architecture

## 2.1 Architecture diagram

The following diagram represents the overall logical architecture and the components implemented or tested throughout the project.

```mermaid
flowchart TB
    U[Administrator / End User]
    G[External Guest User]

    subgraph ID["Identity and Access Layer"]
        ENTRA[Microsoft Entra ID]
        APPREG[SC-WebApp-Identity]
        ROLES[Admin and Viewer Application Roles]
        RBAC[Azure RBAC]
        MI[System Assigned Managed Identity]
    end

    subgraph NETWORK["Network Security Layer"]
        VNET[Azure Virtual Network]
        SUB1[Application Subnet]
        SUB2[Management Subnet]
        SUB3[Private Endpoint Subnet]
        NSG[Network Security Groups]
        FW[Azure Firewall - Phase 6 Lab]
        LB[Azure Load Balancer - Phase 6 Lab]
    end

    subgraph COMPUTE["Compute and Application Layer"]
        VM[Ubuntu Linux VM]
        TAIL[Tailscale Secure Access]
        FLASK[Flask Application]
        GUNICORN[Gunicorn Service]
    end

    subgraph DATA["Data and Secret Management"]
        STORAGE[Azure Storage Account]
        BLOB[Private Blob Container]
        KV[Azure Key Vault]
    end

    subgraph MONITOR["Monitoring and Governance"]
        LAW[Log Analytics Workspace]
        DIAG[Diagnostic Settings]
        KQL[KQL Queries]
        ALERT[Azure Monitor Activity Log Alert]
        POLICY[Azure Policy]
    end

    REPO[GitHub Repository]
    BICEP[Bicep Templates]
    PS[PowerShell Scripts]

    U --> ENTRA
    G --> ENTRA
    ENTRA --> APPREG
    APPREG --> ROLES
    ROLES --> FLASK
    ENTRA --> RBAC
    RBAC --> MI

    U --> TAIL
    TAIL --> VM
    VM --> FLASK
    FLASK --> GUNICORN
    GUNICORN --> STORAGE
    MI --> BLOB
    FLASK --> KV

    VNET --> SUB1
    VNET --> SUB2
    VNET --> SUB3
    SUB1 --> NSG
    NSG --> VM
    FW -. Tested lab architecture .-> VNET
    LB -. Tested lab architecture .-> VNET

    STORAGE --> DIAG
    KV --> DIAG
    DIAG --> LAW
    LAW --> KQL
    LAW --> ALERT

    POLICY --> VNET
    POLICY --> STORAGE
    POLICY --> KV

    REPO --> BICEP
    REPO --> PS
```

**Architecture interpretation:**

- Microsoft Entra ID provides identity authentication and application role assignment.
- Azure RBAC controls access to Azure resources.
- Managed Identity allows the application to access supported Azure services without storing application credentials.
- NSGs control network traffic.
- The Linux VM hosts the application.
- Azure Storage provides application file storage.
- Key Vault provides centralized secret management.
- Log Analytics provides centralized logging and query capabilities.
- Azure Policy enforces governance requirements.
- Bicep and PowerShell provide infrastructure deployment and administration.
- GitHub stores source code, scripts, reports and project documentation.

**Important architecture distinction:** The Firewall and Load Balancer components represent the successfully tested Phase 6 lab. The lab resource group was subsequently deleted. The diagram is a consolidated logical view, not a claim that every component is currently deployed and running together.

---

# 3. Phase 1 – Azure Foundation

## 3.1 Objective

Establish the foundational Azure environment, including resource groups, virtual networking, subnet segmentation, Network Security Groups and cost-management planning.

## 3.2 Architecture

```mermaid
flowchart TB
    SUB[Azure Subscription]
    RG1[rg-securecloud-dev]
    RG2[rg-securecloud-vm]
    RG3[rg-securecloud-iac-lab]

    RG1 --> VNET1[Virtual Network]
    VNET1 --> S1[Application Subnet]
    VNET1 --> S2[Management Subnet]
    S1 --> NSG1[Network Security Group]

    RG2 --> VM[Linux VM Resources]

    RG3 --> VNET2[Bicep Managed VNet]
    VNET2 --> S3[Application Subnet]
    VNET2 --> S4[Management Subnet]
    VNET2 --> S5[Private Endpoint Subnet]
    S3 --> NSG2[Application NSG]

    SUB --> RG1
    SUB --> RG2
    SUB --> RG3
```

## 3.3 Components

| Component | Purpose |
|---|---|
| Azure Subscription | Billing and resource-management boundary |
| Resource Groups | Logical resource organization |
| Virtual Network | Private network communication |
| Subnets | Network segmentation |
| NSG | Network traffic filtering |
| Azure Budget | Spending monitoring |
| Resource Locks | Protection against accidental deletion or modification |

## 3.4 Implementation details

- Azure region: Central India.
- Resource groups created for development, VM and infrastructure-as-code activities.
- Virtual network created for the network lab.
- Subnets created for firewall, management and backend workloads.
- Bicep-managed VNet created with address space `10.30.0.0/16`.
- Bicep application subnet: `10.30.1.0/24`.
- Management subnet: `10.30.2.0/24`.
- Private endpoint subnet: `10.30.3.0/24`.
- NSG associated with the Bicep application subnet.

## 3.5 Configuration procedure

### Step 1 – Create a Resource Group

Azure Portal:

1. Search for Resource Groups.
2. Select Create.
3. Select the Azure subscription.
4. Enter a resource group name.
5. Select Central India.
6. Add project tags.
7. Select Review + Create.

Recommended tags:

| Tag | Value |
|---|---|
| Project | SecureCloud |
| Environment | Development |
| Owner | Portfolio |

### Step 2 – Create a Virtual Network

1. Search for Virtual Networks.
2. Select Create.
3. Select the resource group.
4. Set the region.
5. Configure the address space.
6. Add required subnets.
7. Review and create.

### Step 3 – Create an NSG

1. Search for Network Security Groups.
2. Select Create.
3. Select subscription, resource group and region.
4. Create the NSG.
5. Associate it with the appropriate subnet or NIC.
6. Review inbound and outbound rules.

### Step 4 – Configure cost controls

1. Search for Cost Management + Billing.
2. Open Cost Management.
3. Select Budgets.
4. Select Add.
5. Choose the subscription or resource group scope.
6. Configure budget amount and period.
7. Add alert thresholds.
8. Configure notification recipients.
9. Review and create.

Recommended notification thresholds:

- 50% – Early warning.
- 80% – Budget approaching.
- 100% – Budget reached.

These are notification thresholds, not automatic spending limits.

### Step 5 – Configure resource locks when operationally appropriate

1. Open the resource or resource group.
2. Select Locks.
3. Select Add.
4. Choose CanNotDelete or ReadOnly.
5. Provide a description.
6. Save and verify.

## 3.6 Validation

- Confirm resource groups exist.
- Confirm VNet address spaces and subnet ranges.
- Confirm NSG associations.
- Review resource tags.
- Review cost-management configuration where implemented.

## 3.7 Troubleshooting

| Issue | Cause / Resolution |
|---|---|
| Resource deployment denied by Azure Policy | Required Project tag was missing. Add `Project=SecureCloud` and retry. |
| Resource deployment blocked by location policy | Select an allowed Azure region. |
| PowerShell networking command unavailable | Install and import the Az.Network module. |
| Az.Network installation warning | Az.Accounts was in use; use a separate PowerShell session if required. |

## 3.8 Final status

**Completed with documented deferred items.**

Budget alerts are documented but not enabled. Resource locks were intentionally not applied. A full subscription-wide NSG audit remains deferred.

---

# 4. Phase 2 – Microsoft Entra ID and Identity Management

## 4.1 Objective

Implement identity management, access control and secure authentication using Microsoft Entra ID and Azure RBAC.

## 4.2 Architecture

```mermaid
flowchart TB
    USERS[Users and Administrators]
    ENTRA[Microsoft Entra ID]
    GROUPS[Security Groups]
    RBAC[Azure RBAC]
    SCOPE[Subscription / Resource Group / Resource]
    MI[Managed Identity]
    STORAGE[Azure Storage]

    USERS --> ENTRA
    ENTRA --> GROUPS
    GROUPS --> RBAC
    RBAC --> SCOPE
    MI --> ENTRA
    MI --> STORAGE
```

## 4.3 Components

- Microsoft Entra ID tenant.
- Users and guest identities.
- Security groups.
- Azure RBAC roles.
- Role assignment scopes.
- Managed Identity.

## 4.4 Configuration procedure

1. Open Microsoft Entra ID in Azure Portal.
2. Navigate to Users.
3. Create or review required users.
4. Navigate to Groups.
5. Create security groups according to administrative responsibilities.
6. Open the target Azure resource.
7. Select Access Control (IAM).
8. Select Add role assignment.
9. Choose an appropriate built-in role.
10. Select the user, group or managed identity.
11. Assign the narrowest appropriate scope.
12. Review the role assignment.

For managed identity:

1. Open the target virtual machine or application resource.
2. Select Identity.
3. Enable System assigned identity.
4. Save the configuration.
5. Open the target resource, such as Storage.
6. Open Access Control (IAM).
7. Assign the required data-plane role to the managed identity.

## 4.5 PowerShell examples

```powershell
Connect-AzAccount

Set-AzContext -Subscription "Azure Projects"

Get-AzContext
```

Review resource-group role assignments:

```powershell
Get-AzRoleAssignment -ResourceGroupName "rg-securecloud-iac-lab"
```

## 4.6 Validation

- Confirm successful Azure authentication.
- Confirm the correct subscription context.
- Review role assignments.
- Confirm managed identity is enabled.
- Test the intended access.

## 4.7 Troubleshooting

| Issue | Resolution |
|---|---|
| Access denied | Check role assignment, scope and permissions. |
| Identity cannot access Storage | Assign the appropriate data-plane role. |
| RBAC change not immediately effective | Allow for role-assignment propagation and refresh authentication. |
| Wrong subscription selected | Run Set-AzContext with the correct subscription. |

## 4.8 Final status

**Completed.**

Entra identity, Azure RBAC and managed identity integration were implemented.

---

# 5. Phase 3 – Azure Linux Virtual Machine

## 5.1 Objective

Deploy and administer an Ubuntu Linux virtual machine for hosting the SecureCloud application.

## 5.2 Architecture

```mermaid
flowchart TB
    ADMIN[Administrator]
    TAIL[Tailscale Network]
    VM[Ubuntu 22.04 Linux VM]
    SSH[SSH Access]
    DISK[Managed OS Disk]
    NIC[Network Interface]
    NSG[Network Security Group]
    APP[Application Services]

    ADMIN --> TAIL
    TAIL --> VM
    VM --> SSH
    VM --> DISK
    VM --> NIC
    NIC --> NSG
    VM --> APP
```

## 5.3 Components

| Component | Configuration |
|---|---|
| VM | `vm-securecloud-linux01` |
| Operating system | Ubuntu 22.04 |
| VM size | Standard_B2ats_v2 |
| Private IP | 10.1.1.4 |
| Tailscale IP | 100.96.151.90 |
| OS Disk | Premium SSD LRS, 64 GiB |
| SSH account | azureuser |
| Public IP | None |

## 5.4 Configuration procedure

### Step 1 – Create the VM

1. Open Virtual Machines.
2. Select Create.
3. Choose Azure Virtual Machine.
4. Select subscription and resource group.
5. Select Central India.
6. Select Ubuntu Server 22.04.
7. Select an appropriate VM size.
8. Configure SSH public-key authentication.
9. Configure the virtual network and subnet.
10. Configure the OS disk.
11. Review networking and security settings.
12. Review and create.

### Step 2 – Configure SSH

Use an SSH public key rather than password-based authentication.

Example connection:

```bash
ssh azureuser@10.1.1.4
```

Use the VM's private IP when connected to an appropriate private network or VPN.

### Step 3 – Configure remote administration

1. Install Tailscale on the VM.
2. Authenticate the VM to the intended tailnet.
3. Install Tailscale on the administration device.
4. Confirm connectivity.
5. Test SSH using the Tailscale address.

### Step 4 – Configure application prerequisites

Update the operating system and install the required application dependencies.

Example:

```bash
sudo apt update
sudo apt upgrade -y
```

## 5.5 Validation

- Confirm VM power state.
- Confirm OS version.
- Confirm private IP.
- Test SSH connectivity.
- Confirm disk configuration.
- Confirm Tailscale connectivity.

## 5.6 Troubleshooting

| Issue | Resolution |
|---|---|
| SSH connection failure | Check VM status, SSH key, NSG and network connectivity. |
| No public IP | Use the configured private access method. |
| SSH permission error | Check key permissions and authorized_keys. |
| VM size unavailable | Select a supported size in the chosen region. |
| Unexpected compute charges | Stop and deallocate the VM when it is not required. |

## 5.7 Final status

**Completed.**

The VM was deployed and used for application hosting. It was subsequently deallocated to control costs.

---

# 6. Phase 4 – Azure Storage and Managed Identity

## 6.1 Objective

Implement Azure Blob Storage for application data and configure identity-based access without embedding storage credentials in application code.

## 6.2 Architecture

```mermaid
flowchart TB
    APP[SecureCloud Flask Application]
    MI[System Assigned Managed Identity]
    ENTRA[Microsoft Entra ID]
    RBAC[Storage Blob Data Contributor]
    SA[scsecureclouddata01]
    CONTAINER[app-data Container]
    BLOB[Stored Files]
    LOG[Storage Diagnostic Logs]

    APP --> MI
    MI --> ENTRA
    ENTRA --> RBAC
    RBAC --> SA
    SA --> CONTAINER
    CONTAINER --> BLOB
    SA --> LOG
```

## 6.3 Components

- Storage Account: `scsecureclouddata01`.
- Blob container: `app-data`.
- Managed Identity.
- Storage Blob Data Contributor role.
- Storage diagnostic settings.

## 6.4 Configuration procedure

### Step 1 – Create Storage Account

1. Search for Storage Accounts.
2. Select Create.
3. Select subscription and resource group.
4. Configure account name.
5. Select Central India.
6. Choose the required performance and redundancy.
7. Review networking and security.
8. Create the storage account.

### Step 2 – Create Blob Container

1. Open the Storage Account.
2. Navigate to Data Storage.
3. Select Containers.
4. Select Add Container.
5. Enter `app-data`.
6. Set anonymous access to Private.
7. Create the container.

### Step 3 – Enable Managed Identity

1. Open the application VM.
2. Select Identity.
3. Enable System assigned identity.
4. Save.

### Step 4 – Assign Storage Role

1. Open the Storage Account or container.
2. Open Access Control (IAM).
3. Select Add role assignment.
4. Choose Storage Blob Data Contributor.
5. Select the application managed identity.
6. Assign the role at the narrowest suitable scope.

### Step 5 – Configure the application

Use Azure Identity and Azure Storage SDK libraries.

Example package installation:

```bash
pip install azure-identity azure-storage-blob
```

Use DefaultAzureCredential or an appropriate managed identity credential flow.

Avoid storing storage account keys in application source code.

## 6.5 Validation

- Confirm the container exists.
- Confirm public access is disabled.
- Confirm the managed identity has the correct role.
- Upload a test file.
- Confirm the application can access the file.
- Review storage diagnostic logs.

## 6.6 Troubleshooting

| Issue | Resolution |
|---|---|
| Authentication failure | Check managed identity and credential configuration. |
| Authorization failure | Verify Storage Blob Data Contributor assignment and scope. |
| Blob upload denied | Check container access and role propagation. |
| Storage cmdlet unavailable | Install/import Az.Storage. |
| Public access concerns | Disable anonymous blob access and review networking settings. |

## 6.7 Final status

**Completed.**

The application integrated with Azure Blob Storage through Managed Identity. Test uploads and access were successful.

---

# 7. Phase 5 – Web Application Deployment

## 7.1 Objective

Deploy a Python Flask application on the Linux VM and integrate it with Microsoft Entra ID and Azure Storage.

## 7.2 Architecture

```mermaid
flowchart TB
    USER[User]
    ENTRA[Microsoft Entra ID]
    APPREG[SC-WebApp-Identity]
    AUTH[MSAL Authentication]
    FUNNEL[Tailscale Funnel]
    NGINX[Nginx / Reverse Proxy]
    GUNICORN[Gunicorn]
    FLASK[Flask Application]
    STORAGE[Azure Blob Storage]

    USER --> ENTRA
    ENTRA --> APPREG
    APPREG --> AUTH
    USER --> FUNNEL
    FUNNEL --> GUNICORN
    GUNICORN --> FLASK
    FLASK --> STORAGE
```

## 7.3 Components

| Component | Purpose |
|---|---|
| Python | Application runtime |
| Flask | Web framework |
| Gunicorn | Application server |
| systemd | Service management |
| MSAL | Microsoft identity authentication |
| Tailscale Funnel | External application access |
| Azure Storage SDK | Blob operations |

## 7.4 Configuration procedure

### Step 1 – Install Python prerequisites

```bash
sudo apt update
sudo apt install python3 python3-venv python3-pip -y
```

### Step 2 – Create the application environment

```bash
mkdir -p /opt/app-support
```

Create a Python virtual environment:

```bash
python3 -m venv /opt/app-support/venv
```

Activate it:

```bash
source /opt/app-support/venv/bin/activate
```

Install the application dependencies:

```bash
pip install flask gunicorn azure-identity azure-storage-blob msal
```

### Step 3 – Configure the Flask application

Create the application source file:

`/opt/app-support/app.py`

Configure:

- Application routes.
- Authentication.
- Storage integration.
- File listing.
- File upload.
- File download.
- Health endpoint.
- Error handling.

### Step 4 – Configure systemd

Create a systemd service file for the application.

The SecureCloud service uses:

- User: `appoperator`
- Group: `app-support`
- Working directory: `/opt/app-support`
- Environment file: `/etc/securecloud.env`
- Gunicorn bind address: `127.0.0.1:5000`

Example service-management commands:

```bash
sudo systemctl daemon-reload
sudo systemctl enable securecloud
sudo systemctl start securecloud
```

Check service status:

```bash
sudo systemctl status securecloud
```

### Step 5 – Configure environment variables

Store sensitive configuration in a protected environment file.

Example:

`/etc/securecloud.env`

Restrict permissions:

```bash
sudo chmod 600 /etc/securecloud.env
```

Do not commit environment files, client secrets or credentials to GitHub.

### Step 6 – Configure authentication

1. Open Microsoft Entra ID.
2. Navigate to App registrations.
3. Register the application.
4. Configure the redirect URI.
5. Record the application/client ID and tenant ID.
6. Configure MSAL in the application.
7. Test sign-in and callback handling.

### Step 7 – Configure external access

The project used Tailscale Funnel to expose the application through its configured HTTPS endpoint.

The application was proxied to the local Gunicorn service.

## 7.5 Validation

- Open the application URL.
- Confirm the application responds.
- Test `/health`.
- Test Entra sign-in.
- Test application file operations.
- Confirm the systemd service is active.

## 7.6 Troubleshooting

| Issue | Resolution |
|---|---|
| Application unavailable | Check systemd service and Gunicorn logs. |
| Port connection failure | Confirm Gunicorn bind address and proxy configuration. |
| Funnel URL unavailable | Check Tailscale Serve/Funnel configuration. |
| Authentication redirect failure | Verify exact redirect URI in Entra app registration. |
| Environment configuration failure | Check environment file location, permissions and variables. |
| Python dependency error | Activate the correct virtual environment and install required packages. |

## 7.7 Final status

**Completed.**

The Flask application was deployed and integrated with authentication and Azure Storage.

---

# 8. Phase 6 – Azure Load Balancer and Firewall Architecture

## 8.1 Objective

Demonstrate network traffic distribution and controlled ingress/egress through Azure Load Balancer and Azure Firewall.

## 8.2 Architecture

```mermaid
flowchart TB
    INTERNET[Internet]
    LB[Azure Public Load Balancer]
    BP[Backend Pool]
    VM1[Backend VM 01]
    VM2[Backend VM 02]
    NSG[Backend NSG]
    FW[Azure Firewall]
    VNET[Virtual Network]
    INTERNET --> LB
    LB --> BP
    BP --> VM1
    BP --> VM2
    VM1 --> NSG
    VM2 --> NSG
    FW --> VNET
```

## 8.3 Components

- Virtual Network.
- AzureFirewallSubnet.
- AzureFirewallManagementSubnet.
- Backend subnet.
- Azure Firewall.
- Public Load Balancer.
- Backend pool.
- Health probe.
- Load-balancing rule.
- NSG.

## 8.4 Configuration procedure

### Step 1 – Create the network

1. Open Virtual Networks.
2. Create the lab VNet.
3. Configure address space `10.20.0.0/16`.
4. Create AzureFirewallSubnet.
5. Create AzureFirewallManagementSubnet where required by the selected deployment design.
6. Create the backend subnet.

### Step 2 – Deploy backend VMs

1. Create the backend virtual machines.
2. Attach them to the backend subnet.
3. Configure appropriate NSGs.
4. Install a web server or test application.
5. Confirm the backend services are responding.

### Step 3 – Create Load Balancer

1. Search for Load Balancers.
2. Select Create.
3. Choose the required SKU and public/private configuration.
4. Configure frontend IP.
5. Create a backend pool.
6. Add backend VM network interfaces.
7. Create a health probe.
8. Create a load-balancing rule.
9. Configure required inbound and outbound rules.

### Step 4 – Deploy Azure Firewall

1. Create an Azure Firewall resource.
2. Select the lab VNet.
3. Configure the required firewall subnet.
4. Configure public IP and management settings as required.
5. Create firewall policy or rules.
6. Configure routing according to the intended traffic flow.
7. Test permitted and denied traffic.

### Step 5 – Validate Load Balancing

- Confirm backend VMs are healthy.
- Confirm health probe status.
- Test frontend connectivity.
- Confirm traffic reaches healthy backend instances.

## 8.5 Troubleshooting

| Issue | Resolution |
|---|---|
| Load Balancer backend unhealthy | Check health probe, service port and NSG rules. |
| Frontend connection failure | Review frontend IP, rule, backend pool and routing. |
| Backend service unavailable | Check web service status on the VM. |
| Firewall traffic blocked | Review firewall rules, routes and network configuration. |
| Incorrect subnet configuration | Verify address ranges and required firewall subnet names. |

## 8.6 Final status

**Completed and tested.**

The Phase 6 lab demonstrated backend health and Load Balancer connectivity. The lab resource group was deleted after testing to avoid unnecessary ongoing costs.

The diagram is a reference architecture for the tested lab, not a currently deployed production environment.

---

# 9. Phase 7 – Windows 11 Azure Administration

## 9.1 Objective

Use Windows 11 and PowerShell to administer and inspect Azure infrastructure.

## 9.2 Architecture

```mermaid
flowchart TB
    PC[Windows 11 Administration Device]
    PS[Windows PowerShell 5.1]
    AZ[Az PowerShell Modules]
    AUTH[Azure Authentication]
    SUB[Azure Subscription]
    RG[Resource Groups]
    RES[Azure Resources]

    PC --> PS
    PS --> AZ
    AZ --> AUTH
    AUTH --> SUB
    SUB --> RG
    RG --> RES
```

## 9.3 Components

- Windows 11.
- Windows PowerShell 5.1.
- Az.Accounts.
- Az.Compute.
- Az.Network.
- Az.Resources.
- Az.Storage.

## 9.4 Configuration procedure

### Step 1 – Install Azure PowerShell modules

Open PowerShell.

Install the required modules:

```powershell
Install-Module Az -Scope CurrentUser
```

### Step 2 – Connect to Azure

```powershell
Connect-AzAccount
```

### Step 3 – Select subscription

```powershell
Set-AzContext -Subscription "Azure Projects"
```

### Step 4 – Review Azure resources

```powershell
Get-AzResourceGroup
```

```powershell
Get-AzResource
```

```powershell
Get-AzNetworkSecurityGroup
```

```powershell
Get-AzStorageAccount
```

```powershell
Get-AzVirtualNetwork
```

### Step 5 – Review VM status

```powershell
Get-AzVM -Status
```

### Step 6 – Generate inventory

Use the project inventory script:

`scripts/Get-SecureCloudInventory.ps1`

The script exports Azure inventory reports under `reports/`.

## 9.5 Troubleshooting

| Issue | Resolution |
|---|---|
| Az command not recognized | Install and import the required Az module. |
| Module installation warning | Check for modules currently loaded in another PowerShell session. |
| Unsupported Get-AzVMSize parameter | Use the syntax supported by the installed Az.Compute version or Azure CLI. |
| Wrong subscription context | Use Get-AzContext and Set-AzContext. |
| Storage cmdlet unavailable | Install/import Az.Storage. |

## 9.6 Final status

**Completed – Read-only administration exercises documented.**

Additional write and modification exercises were intentionally deferred.

---

# 10. Phase 8 – Bicep, PowerShell and GitHub

## 10.1 Objective

Automate infrastructure deployment, create reusable scripts, manage source code and maintain deployment documentation.

## 10.2 Architecture

```mermaid
flowchart TB
    ADMIN[Administrator]
    PS[PowerShell]
    BICEP[Bicep Templates]
    ARM[Azure Resource Manager]
    AZURE[Azure Resources]
    GIT[Git]
    GH[GitHub Repository]
    REPORTS[Inventory Reports]
    DOCS[Documentation]

    ADMIN --> PS
    PS --> BICEP
    BICEP --> ARM
    ARM --> AZURE
    ADMIN --> GIT
    GIT --> GH
    PS --> REPORTS
    GH --> DOCS
```

## 10.3 Components

- Bicep templates.
- Azure Resource Manager.
- PowerShell deployment and inventory scripts.
- Git.
- GitHub.
- CSV reports.
- Markdown documentation.

## 10.4 Bicep implementation

Project files include:

- `bicep/main.bicep`
- `bicep/main.json`
- `bicep/network.bicep`

The Bicep deployment created:

- Resource Group: `rg-securecloud-iac-lab`
- VNet: `vnet-securecloud-iac`
- NSG: `nsg-securecloud-app`
- Application subnet.
- Management subnet.
- Private endpoint subnet.

### Configuration procedure

1. Install Azure CLI or configure the required Bicep tooling.
2. Authenticate to Azure.
3. Select the intended subscription.
4. Prepare the Bicep template.
5. Validate the template.
6. Run a what-if deployment.
7. Review planned changes.
8. Deploy the template.
9. Validate created resources.
10. Commit templates to GitHub.

Example validation:

```powershell
az bicep build --file .\bicep\main.bicep
```

Example what-if:

```powershell
az deployment sub what-if --location centralindia --template-file .\bicep\main.bicep
```

Example deployment:

```powershell
az deployment sub create --location centralindia --template-file .\bicep\main.bicep
```

## 10.5 GitHub workflow

```powershell
git status
git add .
git commit -m "Update SecureCloud infrastructure documentation"
git push origin main
```

Review changes before using `git add .` to avoid committing credentials, environment files or generated sensitive data.

## 10.6 Troubleshooting

| Issue | Resolution |
|---|---|
| Bicep deployment denied by policy | Add required Project tag. |
| Template validation failure | Check resource properties, API versions and parameter values. |
| What-if indicates unexpected changes | Review scope and existing resource configuration before deployment. |
| Git push failure | Check remote URL, authentication and branch status. |
| Sensitive files detected | Remove them from the commit and rotate exposed credentials if necessary. |

## 10.7 Final status

**Completed.**

Bicep deployment, PowerShell administration, inventory reporting, GitHub source control and documentation were implemented.

---

# 11. Security Enhancement – Application-Level RBAC

This is an additional enhancement beyond the original eight-phase roadmap.

## 11.1 Objective

Implement application-level authorization using Microsoft Entra ID Application Roles.

## 11.2 Architecture

```mermaid
flowchart TB
    ADMIN[Administrator]
    VIEWER[External Guest]
    ENTRA[Microsoft Entra ID]
    APP[SC-WebApp-Identity]
    ROLE1[SecureCloud.Admin]
    ROLE2[SecureCloud.Viewer]
    PORTAL[SecureCloud Flask Portal]

    ADMIN --> ENTRA
    VIEWER --> ENTRA
    ENTRA --> APP
    APP --> ROLE1
    APP --> ROLE2
    ROLE1 --> PORTAL
    ROLE2 --> PORTAL

    PORTAL --> A[View and Download]
    PORTAL --> B[Upload - Admin Only]
```

## 11.3 Components

- Microsoft Entra application registration.
- Application roles.
- Admin role.
- Viewer role.
- Guest user.
- MSAL authentication.
- Flask role-based authorization.

## 11.4 Configuration procedure

### Step 1 – Create application registration

1. Open Microsoft Entra ID.
2. Select App registrations.
3. Select New registration.
4. Enter the application name.
5. Configure supported account types.
6. Register the application.

### Step 2 – Configure redirect URI

1. Open the application registration.
2. Select Authentication.
3. Add the appropriate Web redirect URI.
4. Save.

### Step 3 – Create application roles

1. Open App roles.
2. Add `SecureCloud.Admin`.
3. Add `SecureCloud.Viewer`.
4. Configure allowed member types.
5. Save the roles.

### Step 4 – Assign users

1. Open Enterprise Applications.
2. Select the registered application.
3. Open Users and groups.
4. Add the required user.
5. Assign the appropriate application role.

### Step 5 – Implement authorization in Flask

1. Read the authenticated user's role claims.
2. Validate role membership.
3. Protect restricted routes.
4. Allow Admin and Viewer to access permitted functions.
5. Restrict upload to Admin.

### Step 6 – Test authorization

- Admin can view, download and upload.
- Viewer can view and download.
- Viewer upload attempt returns HTTP 403.
- External guest authentication is tested.

## 11.5 Troubleshooting

| Issue | Resolution |
|---|---|
| User authenticates but cannot access application | Verify role assignment and token claims. |
| Viewer can see upload control | Check application-side role validation and UI logic. |
| Upload returns HTTP 403 | Expected for Viewer; verify Admin role when testing authorized uploads. |
| Redirect URI mismatch | Ensure exact URI matches Entra registration. |
| Guest user cannot sign in | Review guest invitation acceptance and enterprise application assignment. |

## 11.6 Final status

**Completed and tested.**

Application roles and external guest access were implemented and validated.

---

# 12. Security Enhancement – Azure Key Vault

This is the second additional security enhancement.

## 12.1 Objective

Implement centralized secret management using Azure Key Vault and integrate diagnostic logging with Log Analytics.

## 12.2 Architecture

```mermaid
flowchart TB
    ADMIN[Authorized Administrator]
    ENTRA[Microsoft Entra ID]
    RBAC[Key Vault Secrets Officer]
    KV[Key Vault]
    SECRET[SecureCloud-TestSecret]
    DIAG[Diagnostic Settings]
    LAW[Log Analytics Workspace]
    QUERY[KQL Audit Query]

    ADMIN --> ENTRA
    ENTRA --> RBAC
    RBAC --> KV
    KV --> SECRET
    KV --> DIAG
    DIAG --> LAW
    LAW --> QUERY
```

## 12.3 Components

| Component | Configuration |
|---|---|
| Key Vault | `kv-securecloud-dev01` |
| Resource Group | `rg-securecloud-iac-lab` |
| Region | Central India |
| Permission model | Azure RBAC |
| Role | Key Vault Secrets Officer |
| Test secret | SecureCloud-TestSecret |
| Log Analytics | `law-securecloud-monitor` |

## 12.4 Configuration procedure

### Step 1 – Create Key Vault

1. Search for Key Vaults.
2. Select Create.
3. Choose the subscription and resource group.
4. Enter a globally unique vault name.
5. Select Central India.
6. Select Standard tier.
7. Choose Azure RBAC permission model.
8. Review networking settings.
9. Add the required Project tag.
10. Create the vault.

### Step 2 – Assign Key Vault permissions

1. Open the vault.
2. Select Access Control (IAM).
3. Select Add role assignment.
4. Choose Key Vault Secrets Officer.
5. Select the authorized administrator.
6. Review and save.

### Step 3 – Create a test secret

1. Open Key Vault.
2. Select Secrets.
3. Select Generate/Import.
4. Enter secret name.
5. Enter a dummy test value.
6. Set content type.
7. Configure expiry.
8. Create the secret.

Never use actual production credentials as portfolio test data.

### Step 4 – Configure diagnostics

1. Open Key Vault.
2. Select Diagnostic settings.
3. Add a diagnostic setting.
4. Select the relevant audit category or category group.
5. Select Send to Log Analytics workspace.
6. Choose `law-securecloud-monitor`.
7. Save.

### Step 5 – Query logs

Example KQL:

```kusto
AzureDiagnostics
| where ResourceProvider == "MICROSOFT.KEYVAULT"
| where Category == "AuditEvent"
| project TimeGenerated, OperationName, ResultType, httpStatusCode_s
| order by TimeGenerated desc
```

## 12.5 Troubleshooting

| Issue | Resolution |
|---|---|
| Vault deployment denied | Add required Project tag. |
| Secret creation denied | Check Key Vault RBAC role and scope. |
| Secret not visible | Verify authorization and selected vault. |
| Audit table unavailable | Check diagnostic configuration and available log destination tables. |
| No expected secret retrieval event | Generate a controlled test operation and investigate the available audit records. |

## 12.6 Validation and limitation

- Key Vault deployment succeeded.
- Test secret was created and retrieved through the portal.
- Diagnostic settings were configured.
- Log Analytics returned successful VaultGet audit events.
- A SecretGet event was not independently confirmed.

## 12.7 Final status

**Completed with audit-verification limitation documented.**

---

# 13. Centralized Monitoring and Governance

Monitoring and governance capabilities were implemented across the project.

## 13.1 Architecture

```mermaid
flowchart TB
    SUB[Azure Subscription]
    STORAGE[Storage Account]
    KV[Key Vault]
    DIAG[Diagnostic Settings]
    LAW[Log Analytics]
    KQL[KQL Queries]
    ALERT[Activity Log Alert]
    POLICY[Azure Policy]

    SUB --> DIAG
    STORAGE --> DIAG
    KV --> DIAG
    DIAG --> LAW
    LAW --> KQL
    SUB --> ALERT
    POLICY --> SUB
```

## 13.2 Implemented controls

- Log Analytics workspace: `law-securecloud-monitor`.
- Activity Log diagnostic setting: `SecureCloud-ActivityLogs`.
- Storage diagnostic setting: `SecureCloud-Storage-Audit`.
- Key Vault diagnostic setting: `SecureCloud-KeyVault-Audit`.
- Activity Log alert: `SecureCloud-FailedAdminOperations`.
- Custom Project tag policy.
- Allowed locations policy.

## 13.3 Saved KQL queries

1. SecureCloud - Failed Azure Activity
2. SecureCloud - Failed Storage Operations
3. SecureCloud - Successful Storage Operations
4. SecureCloud - Azure Resource Changes

## 13.4 Important monitoring lessons

- Diagnostic settings must be configured on the correct resource.
- Logs may appear in different tables depending on diagnostic configuration and destination.
- Data ingestion and retention can incur charges.
- An alert without an Action Group does not provide an email notification workflow.
- A successful query does not necessarily prove that every expected event type is being collected.

---

# 14. Project Troubleshooting Register

This section records actual implementation problems and the lessons learned.

| Area | Problem encountered | Resolution / lesson |
|---|---|---|
| Azure Policy | Key Vault creation denied | Added mandatory Project tag. |
| Azure PowerShell | New-AzVirtualNetwork unavailable | Installed and imported Az.Network. |
| PowerShell modules | Az.Accounts module in use | Used a separate session where necessary. |
| VM sizing | Get-AzVMSize syntax unsupported | Used Azure CLI to list regional VM sizes. |
| KQL | String and long type comparison error | Used explicit type conversion in the query. |
| Log Analytics | Failed to retrieve schema | Registered Microsoft.Insights resource provider and retried. |
| Query management | Query saved but category not added | Saved the query and retained it in the same saved-query area. |
| Tailscale | No Serve configuration | Configured Funnel/Serve to proxy the application. |
| Application connectivity | Connection failure | Investigated the VM service, proxy, port and network path. |
| Load Balancer | Backend health required validation | Checked health probe, backend service and NSG. |
| Application RBAC | Viewer upload rejected with 403 | Confirmed expected role restriction. |
| Key Vault diagnostics | AZKVAuditLogs table did not return expected records | Queried AzureDiagnostics and confirmed VaultGet records. |

## 14.1 Standard troubleshooting methodology

For future Azure incidents, follow this sequence:

1. Identify the affected resource.
2. Confirm resource state.
3. Check the relevant configuration.
4. Review identity and RBAC.
5. Check networking and NSG rules.
6. Review application or service logs.
7. Review Azure Activity Logs.
8. Query Log Analytics.
9. Identify root cause.
10. Apply the smallest corrective change.
11. Retest the affected operation.
12. Document the incident and resolution.

---

# 15. Repository Structure and Documentation

Recommended repository structure:

```text
azure-securecloud-zero-trust/
│
├── README.md
│
├── docs/
│   ├── SECURECLOUD-ZERO-TRUST-MASTER-GUIDE.md
│   ├── azure-budget-and-cost-alerts.md
│   ├── azure-nsg-security-audit.md
│   ├── azure-resource-locks.md
│   ├── azure-key-vault-secrets-management.md
│   ├── microsoft-defender-for-cloud.md
│   ├── phase-07-windows11-azure-administration.md
│   └── ...
│
├── bicep/
│   ├── main.bicep
│   ├── main.json
│   └── network.bicep
│
├── scripts/
│   └── Get-SecureCloudInventory.ps1
│
├── reports/
│   ├── azure-resource-groups.csv
│   ├── azure-resource-inventory.csv
│   ├── azure-storage-inventory.csv
│   ├── azure-vm-status.csv
│   └── deployment-validation.csv
│
└── phase-09-application-rbac.md
```

The master guide should become the primary entry point. Existing detailed documents can remain as supporting references.

Before publishing, review all reports and documentation for subscription IDs, personal email addresses, IP addresses, tokens, secrets, credentials and other information that should not be publicly exposed.

---

# 16. Evidence and Screenshots

A professional portfolio should include implementation evidence.

Recommended screenshots:

| Evidence | What it demonstrates |
|---|---|
| Azure Resource Groups | Resource organization |
| VNet and Subnets | Network segmentation |
| NSG rules | Network security |
| Entra application registration | Identity integration |
| Managed Identity | Passwordless resource access |
| Storage container | Data storage |
| Linux VM | Compute administration |
| Flask application | Application deployment |
| Application role assignments | Authorization |
| Viewer 403 response | Access restriction |
| Key Vault secret metadata | Secret management |
| Log Analytics queries | Monitoring and investigation |
| Bicep deployment | Infrastructure as Code |
| GitHub repository | Source control and documentation |

Screenshots should show only the relevant configuration and must not reveal credentials, secret values, personal information or sensitive identifiers.

Recommended location:

`docs/images/`

Use meaningful filenames such as:

- `01-resource-groups.png`
- `02-virtual-network.png`
- `03-entra-application-roles.png`
- `04-managed-identity.png`
- `05-storage-container.png`
- `06-securecloud-portal.png`
- `07-key-vault.png`
- `08-log-analytics.png`
- `09-bicep-deployment.png`

---

# 17. How to Showcase the Project on GitHub

## 17.1 README presentation

The root `README.md` should be a professional project landing page.

Recommended sections:

1. Project title and short description.
2. Overall architecture diagram.
3. Project objectives.
4. Technology stack.
5. Original eight phases.
6. Security enhancements.
7. Key implementation highlights.
8. Screenshots.
9. Repository structure.
10. Link to the master guide.
11. Troubleshooting and lessons learned.
12. Deployment and cost considerations.

Add a direct relative link to the master document:

`[Read the SecureCloud Master Guide](docs/SECURECLOUD-ZERO-TRUST-MASTER-GUIDE.md)`

## 17.2 GitHub presentation

The repository should be public only after sensitive information has been removed and the documentation has been reviewed.

Use:

- A descriptive repository name.
- A clear README.
- A clean directory structure.
- Meaningful commit messages.
- Architecture diagrams.
- Implementation screenshots.
- Bicep and PowerShell examples.
- Troubleshooting documentation.

Do not publish credentials, private keys, real client secrets, secret values or sensitive personal information.

## 17.3 GitHub project description

Suggested description:

**A practical Microsoft Azure Zero-Trust Infrastructure project demonstrating Entra ID, RBAC, Linux, Azure Storage, secure application deployment, networking, Key Vault, monitoring, governance, PowerShell and Bicep.**

---

# 18. How to Present the Project on a Resume

## 18.1 Recommended project title

**Azure SecureCloud – Zero-Trust Cloud Infrastructure Portfolio Project**

## 18.2 Resume description

Implemented an Azure-based secure cloud infrastructure portfolio project demonstrating identity-centric security, network segmentation, infrastructure automation and centralized monitoring.

Key contributions:

- Designed and implemented Azure infrastructure using Resource Groups, Virtual Networks, Subnets and Network Security Groups.
- Integrated Microsoft Entra ID authentication, Azure RBAC, Managed Identity and application-level authorization.
- Deployed and administered Ubuntu Linux infrastructure hosting a Python Flask application.
- Integrated Azure Blob Storage using Managed Identity and role-based data access.
- Implemented and tested Azure Load Balancer and Firewall lab architecture.
- Configured Azure Key Vault, Azure Policy, Log Analytics, diagnostic settings and KQL monitoring.
- Automated infrastructure deployment using Bicep and Azure administration using PowerShell.
- Maintained technical documentation, deployment reports and source code in GitHub.

**Project repository:** `https://github.com/riyaz-ahmed-taj/azure-securecloud-zero-trust`

## 18.3 Skills to highlight

- Microsoft Azure Administration
- Microsoft Entra ID
- Azure RBAC and Managed Identity
- Azure Networking
- Azure Storage
- Azure Linux Administration
- Azure Key Vault
- Azure Monitor and Log Analytics
- KQL
- Azure Policy
- PowerShell
- Bicep
- Git and GitHub
- Infrastructure as Code
- Zero-Trust Security Principles

---

# 19. Interview Presentation Guide

Use the following sequence when explaining the project:

1. Explain the business and technical objectives.
2. Present the overall architecture.
3. Explain how identity and authentication work.
4. Explain the network design and segmentation.
5. Explain how the Linux VM hosts the application.
6. Demonstrate how Managed Identity accesses Blob Storage.
7. Explain application-level Admin and Viewer permissions.
8. Explain how Key Vault manages secrets.
9. Explain monitoring, KQL and Azure Policy.
10. Explain Bicep and PowerShell automation.
11. Describe two or three real troubleshooting scenarios.
12. Explain cost optimization and security decisions.

A useful interview question to prepare for:

**Why did you use Managed Identity instead of storing Azure Storage credentials in the application?**

Suggested answer:

Managed Identity allows an Azure workload to authenticate to supported Azure services through Microsoft Entra ID without embedding storage account keys or service-principal credentials in application code. Access can be controlled through Azure RBAC, reducing credential exposure and supporting a more secure identity-based architecture.

---

# 20. Future Improvements

These are optional enhancements, not incomplete original phases.

| Improvement | Benefit |
|---|---|
| Enable and test Azure Budgets | Cost monitoring and notifications |
| Complete NSG audit | Stronger network security assurance |
| Configure resource locks selectively | Protection against accidental deletion |
| Add Action Group to Activity Log alert | Operational notifications |
| Verify Key Vault SecretGet audit events | Stronger audit validation |
| Add automated Bicep deployment pipeline | CI/CD and repeatability |
| Add automated application testing | Improved release quality |
| Add Azure Monitor dashboards | Better operational visibility |
| Add Defender for Cloud assessment | Security posture improvement |
| Add architecture screenshots | Better portfolio presentation |

Any new Azure resources should be evaluated against cost, operational requirements and the available subscription credits before deployment.

---

# 21. Final Project Assessment

The SecureCloud project demonstrates practical knowledge of Azure infrastructure administration, identity management, network security, application deployment, governance, monitoring and infrastructure automation.

The original eight phases have been completed as a portfolio implementation, with documented deferred activities.

The two additional security enhancements—application-level RBAC and Azure Key Vault—extend the project's security capabilities.

The project is suitable for demonstrating practical skills relevant to:

- Azure Administrator
- Azure Infrastructure Engineer
- Cloud Systems Administrator
- Hybrid Cloud Engineer
- IT Infrastructure Engineer
- IT Manager

**Final positioning:**

A hands-on Azure Zero-Trust Infrastructure portfolio project demonstrating the implementation, administration, security, monitoring, automation and troubleshooting of cloud infrastructure.

---

**Document maintenance**

Update this master guide whenever a major resource, configuration, architecture or security control changes.

Keep the implementation status accurate. Distinguish between:

- Implemented and tested.
- Implemented but not independently validated.
- Tested and subsequently deleted.
- Documented but not implemented.
- Intentionally deferred.

This distinction is essential for technical accuracy and credibility during interviews.