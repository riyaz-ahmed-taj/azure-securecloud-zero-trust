# Azure Managed Identity

## Project
SecureCloud – Zero-Trust Azure Web Infrastructure

## Identity Details

- Name: uai-securecloud-dev
- Type: User-Assigned Managed Identity
- Resource Group: rg-securecloud-dev
- Region: Central India

## Purpose

Provides passwordless authentication for Azure-hosted
applications accessing other Azure resources.

## Security Design

- No application passwords stored in code.
- No client secrets required for managed identity authentication.
- Access controlled through Azure RBAC.
- Apply least-privilege permissions.

## Status

Identity creation: Pending
Resource association: Pending
RBAC data access: Pending
