# Phase 10 - Azure Key Vault and Secrets Management

## 1. Objective
Implement centralized secrets management using Azure Key Vault to securely store, manage, retrieve, and audit application secrets.

## 2. Azure Key Vault Configuration

| Setting | Configuration |
|---|---|
| Key Vault | `kv-securecloud-dev01` |
| Resource Group | `rg-securecloud-iac-lab` |
| Region | Central India |
| Pricing Tier | Standard |
| Permission Model | Azure RBAC |
| Required Tag | Project = SecureCloud |

## 3. Access Management

Assigned the following Azure built-in role:

- **Key Vault Secrets Officer**
- Scope: `kv-securecloud-dev01`
- Member: Signed-in Azure user account

This role allows authorized secret management without granting unnecessary subscription-level permissions.

## 4. Secret Management

Created a demonstration secret:

| Property | Value |
|---|---|
| Secret Name | `SecureCloud-TestSecret` |
| Test Value | `SecureCloud-Demo-2026` |
| Content Type | `text/plain` |
| Status | Enabled |
| Expiration | 23 December 2027 |

Successfully retrieved the secret value through the Azure Portal.

Note: The demonstration value is not a production credential.

## 5. Diagnostic Logging and Monitoring

Created diagnostic setting:

`SecureCloud-KeyVault-Audit`

Configuration:
- Category group: Audit
- Audit Logs enabled
- Destination: Log Analytics workspace
- Workspace: `law-securecloud-monitor`

### Audit Verification

Verified Key Vault events using the `AzureDiagnostics` table.

Example KQL:

```kusto
AzureDiagnostics
| where TimeGenerated > ago(24h)
| where ResourceProvider == "MICROSOFT.KEYVAULT"
| project TimeGenerated, Category, OperationName, ResultType, CallerIPAddress
| sort by TimeGenerated desc
```

Observed two successful `VaultGet` events.

Note: Secret-specific retrieval events (`SecretGet`) were not independently confirmed during this validation.

## 6. Security Controls Implemented

- Centralized secrets storage.
- Azure RBAC-based access control.
- Secret expiry configuration.
- Key Vault audit logging.
- Log Analytics integration.
- Resource tagging through Azure Policy.

## 7. Future Enhancements

- Integrate Azure Managed Identity with Key Vault.
- Implement automated secret rotation.
- Configure expiry notifications.
- Develop Key Vault security monitoring alerts.
- Integrate application secrets without storing credentials in application configuration files.

## 8. Outcome

Successfully deployed Azure Key Vault, configured RBAC permissions, created and retrieved a test secret, configured audit diagnostics, and verified Key Vault audit events through Log Analytics.