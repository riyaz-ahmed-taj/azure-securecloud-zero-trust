# Phase 1 - Azure Foundation

## Project
SecureCloud - Zero-Trust Azure Infrastructure

## Environment
- Platform: Microsoft Azure
- Subscription: Free
- Operating System: Windows 11
- Repository: GitHub

## Resource Group
rg-securecloud-dev

## Virtual Network
Name: vnet-securecloud-dev
Address Space: 10.10.0.0/16

## Subnets
- snet-web: 10.10.1.0/24
- snet-management: 10.10.2.0/24
- snet-data: 10.10.3.0/24
- snet-security: 10.10.4.0/24

## Network Security Groups
- nsg-web-dev
- nsg-management-dev

## Security
- NSGs associated with respective subnets
- Default inbound deny rule retained
- No unrestricted SSH access

## Cost Strategy
- Avoid paid resources
- Monitor subscription usage
- No Azure Firewall or Bastion deployment
