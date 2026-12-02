
# Microsoft Entra ID – Application Registration

## Project
SecureCloud – Zero-Trust Azure Web Infrastructure

## Application Details

| Setting | Value |
|---|---|
| Application Name | SC-WebApp-Identity |
| Supported Account Type | Single Tenant |
| Application Type | Web application identity |
| Redirect URI | Not configured |
| Client Secret | Not created |

## Application Identifiers

| Identifier | Value |
|---|---|
| Application (Client) ID | YOUR-APPLICATION-CLIENT-ID |
| Directory (Tenant) ID | YOUR-DIRECTORY-TENANT-ID |
| Object ID | YOUR-OBJECT-ID |

## Security Notes

- No client secret has been created.
- Never commit passwords, client secrets, private keys, or access tokens.
- Azure RBAC permissions are configured separately.
- Prefer Managed Identity for Azure-hosted workloads.
- Prefer GitHub Actions OIDC for secure GitHub-to-Azure deployment authentication.

## Purpose

This application registration provides an identity for the
SecureCloud web application to authenticate with Microsoft Entra ID.

## Status

Application registration completed.
Authentication configuration pending.
