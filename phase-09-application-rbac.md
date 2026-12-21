# Phase 09 – Application-Level RBAC and External Guest Access

## 1. Objective

Implement application-level Role-Based Access Control (RBAC) in the SecureCloud Flask application using Microsoft Entra ID Application Roles.

The objective is to provide authenticated access to internal administrators and restricted access to external guest users, enforcing permissions on the application server.

## 2. Architecture

| Component | Implementation |
|---|---|
| Identity provider | Microsoft Entra ID |
| Application | SecureCloud Flask Portal |
| Authentication library | Microsoft Authentication Library (MSAL) |
| Hosting platform | Ubuntu 22.04 Azure Virtual Machine |
| Application server | Gunicorn |
| Storage | Azure Blob Storage |
| Storage authentication | Azure Managed Identity |
| External access | Tailscale Funnel over HTTPS |

## 3. Application Roles

Two application roles were configured in the Microsoft Entra application registration.

### SecureCloud.Admin

Assigned to the administrator account.

Permissions:
- Sign in to the SecureCloud application.
- View stored files.
- Download stored files.
- Upload text files.
- Access Azure Storage diagnostics.

### SecureCloud.Viewer

Assigned to an external Gmail guest account through Microsoft Entra B2B guest access.

Permissions:
- Sign in to the SecureCloud application.
- View stored files.
- Download stored files.

Restrictions:
- Cannot upload files.
- Cannot access Azure Storage diagnostics.

## 4. Authentication and Authorization

**Authentication** verifies the identity of the person signing in.

Microsoft Entra ID handles authentication, and the application uses MSAL for the sign-in flow.

**Authorization** determines what an authenticated user is allowed to do.

The Flask application checks the application roles included in the authenticated user's role claims and applies server-side authorization to protected routes.

This separates identity verification from permission enforcement.

## 5. Server-Side Access Enforcement

A role-based authorization decorator protects restricted Flask routes.

The dashboard also hides the upload form from Viewer users. However, hiding a user-interface element is not treated as a security control by itself.

The backend independently checks permissions and rejects unauthorized requests.

For example, a Viewer attempting to submit an upload request directly receives HTTP 403 Forbidden.

## 6. Security Validation Results

| Validation | Admin | Viewer |
|---|---|---|
| Microsoft Entra sign-in | PASS | PASS |
| List stored files | PASS | PASS |
| Download stored files | PASS | PASS |
| Upload files | PASS | DENIED |
| Storage diagnostics | PASS | DENIED |
| Direct upload POST request | Allowed | HTTP 403 |

### Viewer authorization test

The external Viewer account was tested against restricted application functionality.

Observed results:
- Upload interface was hidden.
- Direct upload request was rejected with HTTP 403.
- Storage diagnostics access was rejected with HTTP 403.
- File listing and downloads remained available.

These tests demonstrate that the application enforces permissions on the server rather than relying only on the user interface.

## 7. File Download Enhancement

The Files page was enhanced to display stored filenames with clickable Download links.

Both Admin and Viewer users can download files after successful authentication and authorization.

Access to the underlying Azure Blob Storage is performed through the application's Managed Identity rather than exposing storage credentials to users.

## 8. Security Considerations

The following controls are implemented:

- Microsoft Entra ID handles user authentication.
- Application roles provide role-based authorization.
- Protected routes enforce authorization on the server.
- Session cookies use Secure and HttpOnly settings.
- Flask session lifetime is configured for one hour.
- Azure Blob Storage access uses Managed Identity.
- External access uses HTTPS through Tailscale Funnel.
- No application secrets or private keys are included in this documentation.

**Access configuration note:** Enterprise application assignment requirements remain disabled pending a final access review. This setting should be reviewed and appropriately restricted before production use.

## 9. Deployment and Functional Validation

The following checks were completed during implementation:

- Python application syntax validation: Passed.
- SecureCloud systemd service: Active during validation.
- Tailscale Funnel: Running during validation.
- Administrator role tests: Passed.
- External Gmail Viewer role tests: Passed.
- File listing and download tests: Passed for both roles.
- Unauthorized Viewer upload test: HTTP 403.
- Unauthorized Viewer diagnostics test: HTTP 403.

## 10. Project Outcome

SecureCloud now supports authenticated administrator access and restricted external guest access using Microsoft Entra ID Application Roles.

The implementation demonstrates:

- Identity-based authentication.
- Application-level RBAC.
- Server-side authorization.
- Microsoft Entra B2B guest access.
- Managed Identity integration with Azure Blob Storage.
- Functional access-control testing.

This phase demonstrates how identity and authorization controls can be applied to a cloud-hosted application as part of a Zero-Trust security approach.

---

*Portfolio lab documentation. The implementation was validated in a development environment and is not a claim of production certification.*