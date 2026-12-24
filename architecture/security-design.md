# Azure SecureCloud - security-design
# SecureCloud – Security Design

## 1. Purpose

This document describes the security architecture and controls implemented in the SecureCloud Zero-Trust Azure Infrastructure project.

The design follows Microsoft Zero Trust principles:

- Verify explicitly.
- Use least-privilege access.
- Assume breach.
- Apply identity-based access controls.
- Monitor and investigate security events.

## 2. Security Architecture Diagram

```mermaid
flowchart TB
    USER["Administrator / External User"]

    subgraph IDENTITY["Identity and Access"]
        ENTRA["Microsoft Entra ID"]
        AUTH["Authentication"]
        ROLES["Application Roles<br/>SecureCloud.Admin / Viewer"]
        RBAC["Azure RBAC"]
    end

    subgraph APP["Application Security"]
        VM["Linux Application VM"]
        FLASK["SecureCloud Flask Application"]
        AUTHZ["Application Authorization"]
    end

    subgraph DATA["Data and Secrets Protection"]
        MI["Managed Identity"]
        STORAGE["Azure Blob Storage"]
        KV["Azure Key Vault"]
    end

    subgraph GOVERNANCE["Security Monitoring and Governance"]
        POLICY["Azure Policy"]
        ACTIVITY["Azure Activity Logs"]
        DIAG["Diagnostic Settings"]
        LAW["Log Analytics Workspace"]
        KQL["KQL Security Investigation"]
    end

    USER --> ENTRA
    ENTRA --> AUTH
    AUTH --> ROLES
    ROLES --> AUTHZ
    AUTHZ --> FLASK
    FLASK --> VM
    VM --> MI
    RBAC --> MI
    MI --> STORAGE
    FLASK -. "Secret management integration" .-> KV

    STORAGE --> DIAG
    KV --> DIAG
    ACTIVITY --> LAW
    DIAG --> LAW
    POLICY --> GOVERNANCE
    LAW --> KQL
```

## 3. Microsoft Entra ID – Identity Management

Microsoft Entra ID provides authentication and identity management for the SecureCloud application.

### Implementation

- Created the application registration `SC-WebApp-Identity`.
- Configured the application redirect URI.
- Integrated authentication using Microsoft Authentication Library (MSAL).
- Configured application roles.
- Added an external guest user for access testing.

### Authentication Flow

1. User opens the SecureCloud application.
2. Application redirects the user to Microsoft Entra ID.
3. User authenticates.
4. Microsoft Entra ID issues the authentication response.
5. Application processes the user's identity and assigned roles.
6. Access is granted according to application authorization rules.

## 4. Application-Level Role-Based Access Control

Two application roles were configured:

| Role | Permissions |
|---|---|
| SecureCloud.Admin | View, download and upload files |
| SecureCloud.Viewer | View and download files |

### Authorization Flow

```mermaid
flowchart TD
    USER["Authenticated User"]
    ROLE{"Assigned Application Role?"}
    ADMIN["SecureCloud.Admin"]
    VIEWER["SecureCloud.Viewer"]
    UPLOAD["Upload Allowed"]
    DOWNLOAD["View / Download Allowed"]
    DENY["Upload Denied - HTTP 403"]

    USER --> ROLE
    ROLE --> ADMIN
    ROLE --> VIEWER
    ADMIN --> UPLOAD
    ADMIN --> DOWNLOAD
    VIEWER --> DOWNLOAD
    VIEWER --> DENY
```

### Validation

- Administrator upload access was tested successfully.
- Viewer upload access was denied with HTTP 403.
- Viewer file viewing and downloading were tested.
- External guest access was configured and tested.

## 5. Azure RBAC and Managed Identity

Azure RBAC controls access to Azure resources.

The application uses a Managed Identity to access Azure Blob Storage without storing storage account credentials in application code.

### Access Flow

1. The application runs on the Azure Linux VM.
2. The VM's Managed Identity obtains an access token.
3. The application requests access to Azure Blob Storage.
4. Azure checks the identity's assigned RBAC permissions.
5. Authorized storage operations are allowed.

### Implementation

- Enabled Managed Identity for the application VM.
- Assigned Storage Blob Data Contributor at the application container scope.
- Used Azure Identity libraries in the Flask application.
- Validated application access to Blob Storage.

## 6. Azure Storage Security