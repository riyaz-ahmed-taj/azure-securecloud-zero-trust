# Phase 09 - Application-Level RBAC and External Guest Access

## Objective
Implement application-level Role-Based Access Control (RBAC) using Microsoft Entra ID Application Roles in the SecureCloud Flask application.

## Architecture
- Identity provider: Microsoft Entra ID
- Application: SecureCloud Flask Portal
- Authentication: Microsoft Authentication Library (MSAL)
- Hosting: Ubuntu 22.04 Azure Virtual Machine
- Web server: Gunicorn
- Storage: Azure Blob Storage
- Identity-based storage access: Managed Identity
- External access: Tailscale Funnel HTTPS

## Application Roles

### SecureCloud.Admin
Assigned to the administrator account.

Permissions:
- Sign in to SecureCloud.
- View stored files.
- Download files.
- Upload text files.
- Access Azure Storage diagnostics.

### SecureCloud.Viewer
Assigned to the external Gmail guest account.

Permissions:
- Sign in to SecureCloud.
- View stored files.
- Download files.

Restrictions:
- Cannot upload files.
- Cannot access storage diagnostics.

## Server-Side Authorization
The Flask application validates the roles claim in the Microsoft Entra ID token.

Authorization is enforced using a role-based decorator on protected routes.

The dashboard hides the upload form for Viewer users. However, security does not rely on hiding the form: the backend independently rejects unauthorized requests.

## Security Validation Results

| Test | Admin | Viewer |
|---|---|---|
| Sign-in | PASS | PASS |
| List stored files | PASS | PASS |
| Download files | PASS | PASS |
| Upload files | PASS | DENIED |
| Storage diagnostics | PASS | DENIED |
| Direct upload POST | Allowed | HTTP 403 |

Viewer direct upload response:

`403 Forbidden: insufficient application role`

Viewer storage diagnostics response:

`403 Forbidden`

## Files Page Enhancement
The Files page displays stored filenames with clickable Download links.

Both Admin and Viewer can download files, subject to successful authentication and authorization.

## Security Considerations
- Authorization is enforced on the server.
- Application roles are not hardcoded to individual email addresses.
- Session cookies use Secure and HttpOnly settings.
- Flask session lifetime is configured to one hour.
- Azure Blob Storage access uses Managed Identity.
- Enterprise Application assignment requirements remain disabled pending final access review.
- No application secrets or private keys are included in this documentation.

## Deployment Validation
- Python syntax validation: Passed.
- SecureCloud systemd service: Active.
- Tailscale Funnel: Running.
- Admin RBAC tests: Passed.
- External Gmail Viewer RBAC tests: Passed.
- Download links: Tested successfully for both roles.

## Project Outcome
SecureCloud now supports authenticated internal administration and restricted external guest access using Microsoft Entra ID Application Roles and server-side authorization.
'@ | Set-Content -Path ".\phase-09-application-rbac.md" -Encoding UTF8
