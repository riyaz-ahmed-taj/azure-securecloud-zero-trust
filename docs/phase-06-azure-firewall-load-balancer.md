# Phase 6 – Azure Firewall and Load Balancer

## 1. Project Overview

**Project:** SecureCloud – Zero-Trust Azure Infrastructure  
**Phase:** 6 – Azure Firewall and Load Balancer  
**Azure Region:** Central India  
**Resource Group:** `rg-securecloud-network-lab`

### Objective

Implement a network security architecture using Azure Firewall, an Internal Standard Load Balancer, a backend Ubuntu VM, Network Security Groups (NSGs), and user-defined routes (UDRs).

The objective was to demonstrate controlled inbound access and firewall-mediated outbound connectivity.

## 2. Network Architecture

**Virtual Network:** `vnet-securecloud-network-lab`  
**Address Space:** `10.20.0.0/16`

| Subnet | Address range | Purpose |
|---|---|---|
| AzureFirewallSubnet | 10.20.0.0/26 | Azure Firewall |
| AzureFirewallManagementSubnet | 10.20.0.64/26 | Firewall management |
| snet-backend | 10.20.1.0/24 | Backend workload |

### Network Security Group

**NSG:** `nsg-securecloud-backend`

Configured inbound rules:

- Priority 100 – Allow HTTP from the firewall subnet.
- Priority 110 – Allow Azure Load Balancer health probes.
- Default security rules retained.

## 3. Backend Virtual Machine

**VM Name:** `vm-sc-web01`  
**Operating System:** Ubuntu Linux  
**VM Size:** Standard_B2ats_v2  
**Private IP:** `10.20.1.4`  
**Public IP:** None

### Web Server

Installed and enabled Nginx.

Validation:

- Nginx service active and running.
- HTTP response returned successfully.
- Backend response:

`SecureCloud Backend - vm-sc-web01`

## 4. Internal Load Balancer

**Name:** `lb-securecloud-internal`  
**SKU:** Standard  
**Frontend:** `10.20.1.10`  
**Backend Pool:** `bp-securecloud-web`

### Configuration

- Backend member: `vm-sc-web01`
- Health probe: TCP port 80
- Load-balancing rule: TCP 80 to backend port 80
- Session persistence: None

The backend VM was registered in the load-balancer backend pool.

## 5. Azure Firewall

**Firewall Name:** `fw-securecloud-lab`  
**SKU:** Basic  
**Private IP:** `10.20.0.4`  
**Public IP:** `40.80.87.162`  
**Firewall Policy:** `fp-securecloud-lab`

### Inbound DNAT Configuration

Created a DNAT rule to forward incoming HTTP traffic:

- Destination: Firewall public IP
- Destination port: TCP 80
- Translated address: `10.20.1.10`
- Translated port: 80
- Source: Restricted to the current client public IP using a /32 rule.

This provides the following traffic path:

`Internet → Azure Firewall → Internal Load Balancer → Backend VM`

### Inbound Validation

Tested from the external Windows laptop:

`curl.exe -I --connect-timeout 15 http://40.80.87.162`

**Result:** HTTP 200 OK.

This confirmed that the inbound DNAT and backend application path were working.

## 6. Outbound Traffic Control

### User-Defined Route

**Route Table:** `rt-securecloud-backend`

Configured the default route:

- Address prefix: `0.0.0.0/0`
- Next-hop type: Virtual appliance
- Next-hop address: `10.20.0.4`
- Associated subnet: `snet-backend`

This directs the backend subnet's default outbound route through Azure Firewall.

### Application Rule

Created an outbound application rule:

- Rule collection: `rc-securecloud-outbound-https`
- Action: Allow
- Source: `10.20.1.0/24`
- Protocol: HTTPS 443
- Destination FQDN: `archive.ubuntu.com`

### Outbound Validation

Tested access to Ubuntu repository metadata:

`https://archive.ubuntu.com/ubuntu/dists/noble/InRelease`

**Result:** HTTP 200 OK.

An additional HTTPS test to `example.com` failed during TLS connection establishment. However, without firewall diagnostic logs, this test is inconclusive and is not treated as confirmed firewall-deny evidence.

## 7. Security and Validation Summary

| Component | Result |
|---|---|
| VNet and subnet configuration | Completed |
| Backend VM and Nginx | Working |
| NSG configuration | Completed |
| Internal Load Balancer | Inbound path validated |
| Azure Firewall Basic | Configured |
| DNAT inbound access | HTTP 200 OK |
| Source IP restriction | Configured |
| Approved outbound HTTPS | HTTP 200 OK |
| Unapproved outbound HTTPS | Inconclusive |
| Firewall diagnostic logging | Skipped to minimize cost |

## 8. Architecture Limitations

- Only one backend VM was deployed; high availability and distribution across multiple backends were not demonstrated.
- The inbound application test used HTTP, not HTTPS.
- The DNAT source allowlist must be updated if the client public IP changes.
- Outbound deny behavior was not conclusively verified using firewall logs.
- Diagnostic settings and Log Analytics integration were skipped to minimize additional cost.
- A successful HTTP response validates the inbound application path, but does not independently prove every possible load-balancing scenario.

## 9. Skills Demonstrated

- Azure Virtual Networks and subnet design
- Azure Firewall Basic deployment
- Firewall Policy and DNAT rules
- Internal Standard Load Balancer
- Backend pools and health probes
- Network Security Groups
- User-Defined Routes
- Controlled outbound application rules
- Linux VM administration
- Nginx installation and validation
- Network troubleshooting using PowerShell and curl
- Azure cost-awareness and resource management

## 10. Cost Management

The lab uses billable Azure resources, including Azure Firewall and the backend VM.

After documentation and evidence collection, the temporary Phase 6 resource group should be removed to prevent unnecessary ongoing charges.

**Cleanup status:** Pending.

---

**Phase 6 outcome:** Implemented and validated a basic Azure network security architecture demonstrating firewall-controlled inbound access through DNAT and an internal load balancer, together with a configured firewall-routed outbound path.