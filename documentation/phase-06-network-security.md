# Phase 06 – Network Security and Access Controls

## 1. Overview

This phase focuses on implementing and documenting network security, identity-based access, and application security controls for the Azure SecureCloud project.

The objective is to reduce unnecessary exposure, protect Azure Storage resources, and ensure that administrative and application access follows least-privilege principles.

## 2. Infrastructure Components

| Component | Configuration |
|---|---|
| Virtual Machine | vm-securecloud-linux01 |
| Operating System | Ubuntu 22.04 LTS |
| Virtual Machine Resource Group | rg-securecloud-vm |
| Storage Account | scsecureclouddata01 |
| Blob Container | app-data |
| Application | SecureCloud Flask Portal |
| Application Port | 5000 |
| Identity | System-assigned Managed Identity |
| Administrative Access | SSH through Tailscale |

## 3. Network Security Configuration

### 3.1 Network Security Group

Reviewed the Network Security Group associated with the VM network interface.

Inbound security controls:

- No custom inbound SSH rule allowing public Internet access.
- Default inbound rules retained.
- No public application port 5000 exposure configured.

Outbound security controls:

- AllowVnetOutBound – Priority 65000.
- AllowInternetOutBound – Priority 65001.
- DenyAllOutBound – Priority 65500.

The VM currently permits outbound Internet connectivity for required application and infrastructure operations.

### 3.2 Private Administrative Access

The Linux VM does not have a public IP address.

Administrative SSH access is performed through Tailscale.

The Flask application is configured to listen on:

`127.0.0.1:5000`

An SSH local port-forwarding tunnel is used to access the application through the administrator's local browser.

This avoids exposing the application port directly to public networks.

## 4. Microsoft Entra ID Authentication

Implemented Microsoft Entra ID authentication for the SecureCloud web application.

Configuration includes:

- Microsoft Entra application registration.
- Single-tenant authentication.
- Web redirect URI configuration.
- MSAL confidential client authentication.
- Application session management.
- Login and logout functionality.

The application uses environment variables to load its authentication configuration.

Client secrets are not stored directly in application source code.

## 5. Managed Identity and Azure RBAC

Enabled the System-assigned Managed Identity on:

`vm-securecloud-linux01`

Assigned the following Azure role:

**Storage Blob Data Contributor**

Assignment scope:

`scsecureclouddata01 / app-data`

This follows the principle of least privilege by limiting the application's storage permissions to the required container.

The application authenticates to Azure Blob Storage using Managed Identity instead of storage account access keys.

## 6. Azure Storage Security

Storage account: `scsecureclouddata01`

Container: `app-data`

Security configuration:

| Security Control | Configuration |
|---|---|
| Anonymous Blob Access | Disabled |
| Secure Transfer | Enabled |
| Minimum TLS Version | TLS 1.2 |
| Blob Container Access | Private |
| Authentication | Managed Identity |
| Authorization | Azure RBAC |
| Soft Delete | 7 days |
| Public Network Access | Enabled from all networks |
| Private Endpoint | Not configured |

### Network Security Improvement

Public network access is currently enabled from all networks.

A Private Endpoint and associated private DNS configuration have not yet been implemented.

Restricting storage network access is identified as a future security enhancement.

## 7. Application Environment Security

Application environment configuration is maintained in:

`/etc/securecloud.env`

Verified file ownership and permissions:

- Owner: root
- Group: root
- Permissions: 600

The systemd service loads the environment variables through an EnvironmentFile configuration.

The application runs under the dedicated Linux account:

`appoperator`

## 8. Application Deployment and Testing

The SecureCloud Flask application is deployed as a systemd-managed Gunicorn service.

Service name:

`securecloud.service`

Application binding:

`127.0.0.1:5000`

The following operations were successfully tested:

| Test | Result |
|---|---|
| Microsoft Entra ID login | Successful |
| Application health endpoint | Successful |
| Managed Identity authentication | Successful |
| Azure Blob Storage connection | Successful |
| List Blob files | Successful |
| Upload text file | Successful |
| Download text file | Successful |
| Downloaded content verification | Successful |

Test files:

- securecloud-test.txt
- webapp-test.txt
- phase6-test.txt

The uploaded test file was downloaded successfully and its contents were verified.

## 9. Security Principles Demonstrated

This phase demonstrates the following cloud security principles:

1. Identity-based authentication.
2. Least-privilege access using Azure RBAC.
3. Managed Identity instead of stored storage credentials.
4. Private application binding.
5. Restricted administrative access.
6. Disabled anonymous Blob access.
7. Secure transport using HTTPS/TLS for Azure Storage.
8. Protected application environment configuration.

## 10. Future Security Enhancements

The following improvements are planned:

- Configure Azure Private Endpoint for Blob Storage.
- Configure private DNS resolution.
- Restrict storage public network access after private connectivity is validated.
- Implement CSRF protection in the Flask application.
- Add application security headers.
- Improve application logging and monitoring.
- Review and restrict unnecessary outbound network traffic.

## 11. Phase 06 Outcome

The SecureCloud application successfully authenticates users through Microsoft Entra ID and accesses Azure Blob Storage through the VM's System-assigned Managed Identity.

File listing, upload, and download operations were successfully validated.

Network access and storage security configurations were reviewed, with additional hardening improvements documented for future implementation.

**Phase 06 status: Core implementation and application validation completed; additional security hardening remains planned.**