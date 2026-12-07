# Phase 4 – Managed Identity and Azure Blob Storage Security

## Objective
Implement secure VM-to-Storage authentication using a System-Assigned Managed Identity and Azure Role-Based Access Control (RBAC), without storing storage account access keys on the virtual machine.

## Azure Resources

| Resource | Configuration |
|---|---|
| Virtual Machine | vm-securecloud-linux01 |
| VM Resource Group | rg-securecloud-vm |
| Storage Account | scsecureclouddata01 |
| Storage Resource Group | rg-securecloud-dev |
| Blob Container | app-data |
| Authentication | System-Assigned Managed Identity |
| Storage Replication | LRS |
| Anonymous Blob Access | Disabled |
| Minimum TLS | 1.2 |

## Identity and Access Management

The system-assigned Managed Identity was enabled on the Ubuntu virtual machine.

RBAC assignments:

| Principal | Role | Scope |
|---|---|---|
| vm-securecloud-linux01 Managed Identity | Storage Blob Data Contributor | app-data container |
| Azure administrator account | Storage Blob Data Reader | app-data container |

The VM identity can upload and manage blobs. The administrator account can view and download blobs without receiving write permissions.

## Authentication and Upload Validation

1. Retrieved an OAuth access token from the Azure Instance Metadata Service (IMDS).
2. Used the Storage resource audience: `https://storage.azure.com/`.
3. Created a test file on the Ubuntu VM.
4. Uploaded the file using the Azure Blob REST API and the Managed Identity token.
5. Verified that `securecloud-test.txt` was visible in the Azure Portal.

No storage account access key was required for this VM authentication test.

## Security Controls

- Anonymous blob access disabled.
- Container access level set to Private.
- Secure transfer required.
- Minimum TLS version set to 1.2.
- Managed Identity used instead of embedded storage credentials.
- RBAC permissions assigned at container scope.
- Blob soft delete enabled for 7 days.
- Container soft delete enabled for 7 days.

## Outcome

Successfully demonstrated passwordless VM-to-Storage authentication using Azure Managed Identity and least-privilege RBAC.

**Status: Core implementation and upload validation completed.**